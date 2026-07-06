#!/usr/bin/env bash
#
# entrypoint.sh — runs INSIDE the container (see Containerfile).
#
# Converts every Markdown slide deck in $SLIDES_DIR/md into:
#   1. $SLIDES_DIR/pptx/<name>.pptx        (pandoc)
#   2. $SLIDES_DIR/pdf/<name>.pdf          (LibreOffice headless)
#   3. $SLIDES_DIR/pdf/<COMBINED_NAME>     (all module PDFs merged, in order)
#
# It is intentionally driven entirely by files, so adding a new module is just
# a matter of dropping another Module-XX-Slides.md into md/ and re-running.
#
# Env vars (all optional):
#   SLIDES_DIR      root slides dir mounted into the container (default /work)
#   REFERENCE_DOC   path to a .pptx pandoc should use as a style template
#   COMBINED_NAME   filename for the merged deck (default below)

set -euo pipefail

SLIDES_DIR="${SLIDES_DIR:-/work}"
MD_DIR="$SLIDES_DIR/md"
PPTX_DIR="$SLIDES_DIR/pptx"
PDF_DIR="$SLIDES_DIR/pdf"
COMBINED_NAME="${COMBINED_NAME:-How-Modern-Programmers-Think-All-Slides.pdf}"

mkdir -p "$PPTX_DIR" "$PDF_DIR"

# LibreOffice needs a writable HOME for its user profile.
export HOME=/tmp

shopt -s nullglob
md_files=("$MD_DIR"/*.md)
if [ ${#md_files[@]} -eq 0 ]; then
    echo "ERROR: no .md files found in $MD_DIR" >&2
    exit 1
fi

echo "==> [1/3] Markdown -> PPTX (pandoc $(pandoc --version | head -1 | awk '{print $2}'))"
for md in "${md_files[@]}"; do
    base="$(basename "$md" .md)"
    printf '    %-28s -> pptx/%s.pptx\n' "$base.md" "$base"
    pandoc "$md" \
        --from markdown \
        --to pptx \
        --slide-level=2 \
        ${REFERENCE_DOC:+--reference-doc="$REFERENCE_DOC"} \
        --output "$PPTX_DIR/$base.pptx"
done

echo "==> [2/3] PPTX -> PDF (LibreOffice headless)"
# Convert every generated pptx in a single invocation — more reliable than
# looping, which can trip over LibreOffice profile locks.
soffice --headless --norestore --nologo --nofirststartwizard \
    --convert-to pdf --outdir "$PDF_DIR" \
    -env:UserInstallation=file:///tmp/lo_profile \
    "$PPTX_DIR"/*.pptx

echo "==> [3/3] Merge module PDFs -> pdf/$COMBINED_NAME"
combined="$PDF_DIR/$COMBINED_NAME"
rm -f "$combined"

# Collect per-module PDFs in sorted (module) order, excluding the combined file.
module_pdfs=()
while IFS= read -r f; do
    module_pdfs+=("$f")
done < <(find "$PDF_DIR" -maxdepth 1 -type f -name '*.pdf' ! -name "$COMBINED_NAME" | sort)

if [ ${#module_pdfs[@]} -eq 0 ]; then
    echo "WARNING: no per-module PDFs to merge" >&2
elif [ ${#module_pdfs[@]} -eq 1 ]; then
    cp "${module_pdfs[0]}" "$combined"
    echo "    only one module PDF; copied to $COMBINED_NAME"
else
    pdfunite "${module_pdfs[@]}" "$combined"
    echo "    merged ${#module_pdfs[@]} module PDFs"
fi

echo "==> Done."
echo "    pptx/ : $(find "$PPTX_DIR" -maxdepth 1 -name '*.pptx' | wc -l) file(s)"
echo "    pdf/  : $(find "$PDF_DIR" -maxdepth 1 -name '*.pdf' | wc -l) file(s) (incl. combined)"
