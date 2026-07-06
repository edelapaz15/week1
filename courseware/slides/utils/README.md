# Slide Toolchain

Containerized pipeline that turns the Markdown slide decks in [`../md`](../md)
into PowerPoint and PDF. Everything runs inside a small Linux container, so the
exact same toolchain works on macOS, Windows, and Linux with no local installs
beyond a container engine.

```
md/*.md  ──pandoc──►  pptx/*.pptx  ──LibreOffice──►  pdf/*.pdf  ──pdfunite──►  pdf/All-Slides.pdf
```

## Prerequisites

- [podman](https://podman.io/) (default) **or** Docker.
  - On Windows/macOS, start the machine once: `podman machine init` then
    `podman machine start` (only needed the first time).
- Nothing else — pandoc and LibreOffice live inside the image.

## Usage

From this `utils/` folder:

**macOS / Linux**

```bash
./convert.sh              # build the image (first run) + convert all decks
./convert.sh --no-build   # skip the build, just re-convert
```

**Windows (PowerShell 7+)**

```powershell
.\convert.ps1             # build the image (first run) + convert all decks
.\convert.ps1 -NoBuild    # skip the build, just re-convert
```

**Use Docker instead of podman**

```bash
CONTAINER_ENGINE=docker ./convert.sh
```
```powershell
$env:CONTAINER_ENGINE = 'docker'; .\convert.ps1
```

Outputs land in [`../pptx`](../pptx) and [`../pdf`](../pdf). The merged deck is
`../pdf/How-Modern-Programmers-Think-All-Slides.pdf`.

## Files

| File | Role |
|------|------|
| `Containerfile` | Defines the Linux image (pandoc + LibreOffice + poppler-utils). |
| `entrypoint.sh` | Runs **inside** the container: does the md → pptx → pdf → merge work. |
| `convert.sh` | Host wrapper for macOS/Linux: builds the image and runs the container. |
| `convert.ps1` | Host wrapper for Windows. |
| `.gitattributes` | Forces LF endings so the scripts run under Linux. |

## Adding or editing a module

1. Add/edit a `Module-XX-Slides.md` in [`../md`](../md).
2. Re-run `./convert.sh` (or `.\convert.ps1`).

The pipeline is file-driven: every `*.md` in `md/` is converted, and the PDFs
are merged in filename (module-number) order, so no script edits are needed.

### Slide Markdown conventions

Decks are authored for pandoc with `--slide-level=2`:

- A YAML block at the top (`title`, `subtitle`, `author`) becomes the title slide.
- `#` headings are **section divider** slides (title only).
- `##` headings start a **content** slide; bullets/code/tables under it are the body.
- No `---` rules and no images — headings drive the slide breaks.

## Theming (optional)

pandoc can style the generated `.pptx` from a reference template. To use one,
set `REFERENCE_DOC` to a `.pptx` path (relative to `/work` inside the container)
and pass it through — e.g. drop `template.pptx` in the slides folder and run:

```bash
podman run --rm -v "$(cd .. && pwd)":/work -e SLIDES_DIR=/work \
  -e REFERENCE_DOC=/work/template.pptx hmpt-slides:latest
```

Generate a starter template to customize with:
`pandoc -o template.pptx --print-default-data-file reference.pptx`.

## Troubleshooting

- **`podman` not found / machine not running** — run `podman machine start`.
- **Permission denied on the volume (SELinux Linux hosts)** — add `:Z` to the
  volume mount in `convert.sh` (`-v "$SLIDES_DIR":/work:Z`).
- **Fonts look off in the PDF** — add more font packages to the `Containerfile`
  (e.g. `fonts-noto`) and rebuild.
