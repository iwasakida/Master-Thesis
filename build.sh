#!/bin/sh
set -eu

cd "$(dirname "$0")"
if ! command -v latexmk >/dev/null 2>&1 || ! command -v lualatex >/dev/null 2>&1; then
    for tex_bin in "$HOME"/.local/share/TinyTeX/bin/*; do
        if [ -x "$tex_bin/latexmk" ]; then
            PATH="$tex_bin:$PATH"
            export PATH
            break
        fi
    done
fi

if ! command -v latexmk >/dev/null 2>&1 || ! command -v lualatex >/dev/null 2>&1; then
    printf '%s\n' 'Install LuaLaTeX and latexmk, or put your TeX Live bin directory on PATH.' >&2
    exit 1
fi

mkdir -p build output/pdf
latexmk -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build ms.tex
cp build/ms.pdf output/pdf/thesis.pdf
printf 'PDF: %s/output/pdf/thesis.pdf\n' "$(pwd)"
