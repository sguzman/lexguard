#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]]
dir=$1
[[ $(jq -er .source.id "$dir/metadata.json") == google-us-tos ]]
[[ $(jq -er .algorithm "$dir/segmented/segmentation.json") == leaf-blocks-v2 ]]
textfile="$dir/segmented/text.txt"
blocks="$dir/segmented/blocks.jsonl"
while IFS=$'\t' read -r clause needle; do
  mapfile -t lines < <(grep -nF -- "$needle" "$textfile" || true)
  [[ ${#lines[@]} == 1 ]] || { printf 'ambiguous/missing pilot anchor: %s (%s matches)\n' "$clause" "${#lines[@]}" >&2; exit 1; }
  line=$(printf '%s' "${lines[0]}" | cut -d: -f1)
  jq -ce --arg id "$clause" --arg text_hash "$(jq -er .text_sha256 "$dir/segmented/segmentation.json")" --argjson index "$((line-1))" -s '.[$index] | select(. != null) | {provisional_id:$id,text_sha256:$text_hash,block:.,status:"anchor_matched_unreviewed"}' "$blocks"
done <<'KEYS'
provisional-service-change-notice	If we make material changes
provisional-terms-amendment-notice	If we materially change these terms
provisional-governing-law	California law will govern these terms
provisional-nonwaivable-rights	By law, you have certain rights
KEYS
