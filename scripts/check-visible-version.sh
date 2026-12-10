#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]]
dir=$1
id=$(jq -er .source.id "$dir/metadata.json")
marker=$(jq -er --arg id "$id" '.sources[]|select(.id==$id)|.expected_version_marker' data/google/sources.json)
hash=$(jq -er .text_sha256 "$dir/segmented/segmentation.json")
[[ "$(sha256sum "$dir/segmented/text.txt" | cut -d' ' -f1)" == "$hash" ]]
bash scripts/verify-capture.sh "$dir" >&2
meta="$dir/extracted/extraction.json"
region="$dir/extracted/main.html"
mainhash=$(jq -er .main_sha256 "$meta")
[[ "$(sha256sum "$region" | cut -d' ' -f1)" == "$mainhash" ]]
[[ "$(jq -er .raw_sha256 "$meta")" == "$(jq -er .sha256 "$dir/metadata.json")" ]]
[[ "$(jq -er .main_sha256 "$dir/segmented/segmentation.json")" == "$mainhash" ]]
selector=$(jq -er .selector "$meta")
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
xp() { xmllint --html --recover --nonet --xpath "$1" "$dir/body.html" 2>/dev/null; }
[[ "$(xp "count($selector)")" == 1 ]]
xp "$selector" > "$tmp"
cmp "$region" "$tmp"
# Marker is registry-controlled; restrict interpolation to a date label.
[[ "$marker" =~ ^Effective\ [A-Za-z]+\ [0-9]{1,2},\ [0-9]{4}$ ]]
# The leaf segmenter may omit labels in div/span. Require a date-leading
# element with exact marker or pipe delimiter, outside script/style/nav.
pred="(normalize-space(string(.))='$marker' or starts-with(normalize-space(string(.)), '$marker |')) and not(ancestor-or-self::script or ancestor-or-self::style or ancestor-or-self::nav or ancestor-or-self::*[@hidden or @aria-hidden='true'])"
count=$(xp "count(($selector)//*[$pred and not(descendant::*[$pred])])")
if [[ "$count" != 1 ]]; then
  echo "Expected one main-region version label; found $count. No version approval." >&2
  exit 1
fi
jq -cn --arg source "$id" --arg marker "$marker" --arg hash "$hash" --arg main "$mainhash" '{source:$source,expected_marker:$marker,text_sha256:$hash,main_sha256:$main,status:"main_region_version_marker_matched_content_unreviewed"}'
