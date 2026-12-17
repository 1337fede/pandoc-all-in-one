#!/bin/bash

CONFIG="$HOME/.pandoc-paths"

NOTES=""
ASSETS=""
INPUT=""

[ -f "$CONFIG" ] && source "$CONFIG"

read -r -p "Please specify notes folder, saved one is: [$NOTES]: " N
read -r -p "Please specify assets folder, saved one is: [$ASSETS]: " A
read -r -p "Please specify input file, saved one is: [$INPUT]: " I

NOTES="${N:-$NOTES}"
ASSETS="${A:-$ASSETS}"
INPUT="${I:-$INPUT}"
OUTPUT="${INPUT%.*}.pdf"

printf 'NOTES=%q\nASSETS=%q\nINPUT=%q\n' \
  "$NOTES" "$ASSETS" "$INPUT" > "$CONFIG"

docker run --rm \
  -v "$NOTES:/data" \
  -v "$ASSETS:/_assets:ro" \
  -v "$ASSETS/fonts:/fonts:ro" \
  -v "$(realpath ./build.sh):/build.sh:ro" \
  -w /data \
  --entrypoint /bin/sh \
  jakobkmar/pandoc-all-in-one \
  -c '
    mkdir -p /data/pandoc_config
    cp /build.sh /data/pandoc_config/
    cp /_assets/frontmatter.yaml /data/pandoc_config/
    cp /_assets/latex-header.tex /data/pandoc_config/
    cp /_assets/mermaid.lua /data/pandoc_config/
    cp /_assets/include-files.lua /data/pandoc_config/
    cp /_assets/formatting-filter.lua /data/pandoc_config/
    cp /_assets/chicago-fullnote-bibliography.csl /data/pandoc_config/

    pandoc "$1" \
      --from=markdown+mark+lists_without_preceding_blankline+implicit_figures \
      --lua-filter=/data/pandoc_config/include-files.lua \
      --lua-filter=/data/pandoc_config/formatting-filter.lua \
      -L /data/pandoc_config/mermaid.lua \
      --metadata-file=/data/pandoc_config/frontmatter.yaml \
      --include-in-header=/data/pandoc_config/latex-header.tex \
      --bibliography="bibliography.bib" \
      --citeproc \
      --pdf-engine=lualatex \
      -o "$2"
  ' sh "$INPUT" "$OUTPUT"
# Add --verbose in the command above if debugging is needed

echo "Generated: $NOTES/$OUTPUT"
