#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
[[ $# == 1 ]] || { echo 'usage: segment.sh CAPTURE_DIRECTORY' >&2; exit 2; }
dir=$1
region="$dir/extracted/main.html"
meta="$dir/extracted/extraction.json"
bash scripts/verify-capture.sh "$dir"
IFS=$'\t' read -r region_hash region_size < <(cargo run --quiet --locked -- inspect "$region")
jq -e --arg h "$region_hash" --argjson n "$region_size" --arg raw "$(jq -er .sha256 "$dir/metadata.json")" '.main_sha256==$h and .main_bytes==$n and .raw_sha256==$raw' "$meta" >/dev/null
tmp=$(mktemp -d "$dir/.segment.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
# Candidate leaf blocks, not a claim of complete contractual coverage.
kinds='self::h1 or self::h2 or self::h3 or self::h4 or self::h5 or self::h6 or self::p or self::li or self::td or self::th or self::blockquote'
main_selector=$(jq -er '.selector | select(type == "string" and length > 0)' "$meta")
# Parse original full HTML, preserving encoding metadata.
selector="($main_selector)//*[($kinds) and not(descendant::*[$kinds]) and not(ancestor::script or ancestor::style or ancestor::nav)]"
xp() { xmllint --html --recover --nonet --xpath "$1" "$dir/body.html" 2>>"$tmp/parser.log"; }
[[ $(xp "count($main_selector)") == 1 ]]
# Confirm the selector resolves to the same serialized region, not just any node.
xp "$main_selector" > "$tmp/reselected.html"
cmp "$region" "$tmp/reselected.html"
rm "$tmp/reselected.html"
count=$(xp "count($selector)")
[[ "$count" =~ ^[0-9]+$ ]] && (( count > 0 && count <= 5000 ))
: > "$tmp/text.txt"
: > "$tmp/blocks.jsonl"
offset=0
for ((i=1; i<=count; i++)); do
  node="($selector)[$i]"
  tag=$(xp "name($node)")
  value=$(xp "normalize-space(string($node))")
  [[ -n "$value" ]] || continue
  # The shell runs in C locale, making length a byte count; UTF-8 is preserved.
  printf '%s' "$value" > "$tmp/block"
  hash=$(sha256sum "$tmp/block")
  hash=$(printf '%s' "$hash" | cut -d' ' -f1)
  size=$(wc -c < "$tmp/block")
  end=$((offset + size))
  printf '%s\n' "$value" >> "$tmp/text.txt"
  jq -cn --arg id "block-$i-$hash" --arg tag "$tag" --arg hash "$hash" --argjson ordinal "$i" --argjson start "$offset" --argjson end "$end" '{id:$id,tag:$tag,ordinal:$ordinal,sha256:$hash,start_byte:$start,end_byte_exclusive:$end,status:"unreviewed"}' >> "$tmp/blocks.jsonl"
  offset=$((end+1))
done
rm -f "$tmp/block"
[[ -s "$tmp/text.txt" && -s "$tmp/blocks.jsonl" ]]
IFS=$'\t' read -r text_hash text_bytes < <(cargo run --quiet --locked -- inspect "$tmp/text.txt")
jq -n --arg raw "$(jq -er .raw_sha256 "$meta")" --arg region "$region_hash" --arg text "$text_hash" --argjson bytes "$text_bytes" --argjson blocks "$(wc -l < "$tmp/blocks.jsonl")" --argjson candidates "$count" '{schema_version:1,algorithm:"leaf-blocks-v2",raw_sha256:$raw,main_sha256:$region,text_sha256:$text,text_bytes:$bytes,block_count:$blocks,candidate_count:$candidates,status:"candidate_segmentation_unreviewed"}' > "$tmp/segmentation.json"
[[ ! -e "$dir/segmented" ]]
mv -T --no-clobber "$tmp" "$dir/segmented"
[[ ! -d "$tmp" && -f "$dir/segmented/segmentation.json" ]]
bash scripts/verify-segmentation.sh "$dir" >&2
jq -c . "$dir/segmented/segmentation.json"
