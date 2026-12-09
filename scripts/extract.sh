#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]] || { echo 'usage: extract.sh CAPTURE_DIRECTORY' >&2; exit 2; }
dir=$1
bash scripts/verify-capture.sh "$dir"
tmp=$(mktemp -d "$dir/.extract.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
# Prefer an explicit semantic main landmark, including ARIA role="main".
# A union deduplicates a main element that also has the role.
selector='//main | //*[@role="main"]'
xpath() { xmllint --html --recover --nonet --xpath "$1" "$dir/body.html" 2>>"$tmp/parser.log"; }
count=$(xpath "count($selector)")
if [[ "$count" != 1 ]]; then
  # Publish only aggregate structure, not page text or attribute values.
  for candidate in '//main' '//*[@role="main"]' '//article' '//*[@id="content"]' '//*[@id="main"]' '//*[@id="main-content"]' '//h1' '//h2' '//p' '//*[@role="article"]'; do
    printf 'structure count(%s)=%s\n' "$candidate" "$(xpath "count($candidate)")" >&2
  done
  echo 'Expected exactly one semantic main region; inspect structure before expanding selectors' >&2
  exit 1
fi
xpath "$selector" > "$tmp/main.html"
IFS= -r hash size < <(cargo run --quiet --locked -- inspect "$tmp/main.html")
jq -n --arg hash "$hash" --argjson size "$size" --arg raw "$(jq -er .sha256 "$dir/metadata.json")" --arg parser "$(xmllint --version 2>&1 | head -n 1)" --arg selector "$selector" '{schema_version:1,raw_sha256:$raw,main_sha256:$hash,main_bytes:$size,parser:$parser,selector:$selector,status:"main_region_unreviewed"}' > "$tmp/extraction.json"
[[ ! -e "$dir/extracted" ]] || { echo 'Extraction already exists; refusing overwrite' >&2; exit 1; }
mv -T --no-clobber "$tmp" "$dir/extracted"
[[ ! -d "$tmp" && -f "$dir/extracted/extraction.json" ]]
jq -c . "$dir/extracted/extraction.json"
\t' read -r hash size < <(cargo run --quiet --locked -- inspect "$tmp/main.html")
jq -n --arg hash "$hash" --argjson size "$size" --arg raw "$(jq -er .sha256 "$dir/metadata.json")" --arg parser "$(xmllint --version 2>&1 | head -n 1)" '{schema_version:1,raw_sha256:$raw,main_sha256:$hash,main_bytes:$size,parser:$parser,selector:"//main",status:"main_region_unreviewed"}' > "$tmp/extraction.json"
[[ ! -e "$dir/extracted" ]] || { echo 'Extraction already exists; refusing overwrite' >&2; exit 1; }
mv -T --no-clobber "$tmp" "$dir/extracted"
[[ ! -d "$tmp" && -f "$dir/extracted/extraction.json" ]]
jq -c . "$dir/extracted/extraction.json"
