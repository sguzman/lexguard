#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]] || { echo 'usage: extract.sh CAPTURE_DIRECTORY' >&2; exit 2; }
dir=$1
bash scripts/verify-capture.sh "$dir"
tmp=$(mktemp -d "$dir/.extract.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
# Recover HTML using the pinned libxml2 parser. Extract the main region only.
# Fail closed if the expected semantic container is missing or ambiguous.
xmllint --html --recover --nonet --xpath 'count(//main)' "$dir/body.html" > "$tmp/count" 2>"$tmp/parser.log"
[[ $(cat "$tmp/count") == 1 ]] || { echo 'Expected exactly one main element' >&2; exit 1; }
xmllint --html --recover --nonet --xpath '//main' "$dir/body.html" > "$tmp/main.html" 2>>"$tmp/parser.log"
# Keep structured main markup locally; this is not yet a complete clause extraction.
IFS=$'\t' read -r hash size < <(cargo run --quiet --locked -- inspect "$tmp/main.html")
jq -n --arg hash "$hash" --argjson size "$size" --arg raw "$(jq -er .sha256 "$dir/metadata.json")" --arg parser "$(xmllint --version 2>&1 | head -n 1)" '{schema_version:1,raw_sha256:$raw,main_sha256:$hash,main_bytes:$size,parser:$parser,selector:"//main",status:"main_region_unreviewed"}' > "$tmp/extraction.json"
[[ ! -e "$dir/extracted" ]] || { echo 'Extraction already exists; refusing overwrite' >&2; exit 1; }
mv -T --no-clobber "$tmp" "$dir/extracted"
[[ ! -d "$tmp" && -f "$dir/extracted/extraction.json" ]]
jq -c . "$dir/extracted/extraction.json"
