#!/bin/bash
# Compila cada diagrama .tex a PDF y SVG (texto convertido a trazos).
set -e
cd "$(dirname "$0")"
for f in ${@:-*.tex}; do
  [ "$f" = estilo.tex ] && continue
  b=${f%.tex}
  lualatex -interaction=nonstopmode -halt-on-error "$b.tex" > "/tmp/$b.log" 2>&1 || { echo "ERROR en $b (ver /tmp/$b.log)"; grep -m3 '^!' "/tmp/$b.log"; continue; }
  pdf2svg "$b.pdf" "$b.svg"
  rm -f "$b.aux" "$b.log"
  echo "ok $b"
done
