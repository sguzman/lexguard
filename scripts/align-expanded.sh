#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]]
dir=$1
source=$(jq -er .source.id "$dir/metadata.json")
case "$source" in google-us-tos|google-us-privacy) ;; *) exit 2 ;; esac
keys="data/google/anchors/$source.tsv"
seg="$dir/segmented/segmentation.json"
textfile="$dir/segmented/text.txt"
blocks="$dir/segmented/blocks.jsonl"
[[ $(jq -er .algorithm "$seg") == leaf-blocks-v2 ]]
text_hash=$(jq -er .text_sha256 "$seg")
[[ $(sha256sum "$textfile" | cut -d" " -f1) == "$text_hash" ]]
[[ $(wc -l < "$textfile") == "$(wc -l < "$blocks")" ]]
while IFS=$'\t' read -r id needle; do
  [[ -n "$id" && -n "$needle" ]]
  mapfile -t matches < <(grep -inF -- "$needle" "$textfile" || true)
  indices=()
  for match in "${matches[@]}"; do
    line=${match%%:*}
    indices+=("$((line-1))")
  done
  selected=$(printf "%s\n" "${indices[@]}" | jq -Rsc 'split("\n") | map(select(length>0)|tonumber)')
  jq -cn --arg id "$id" --arg text_hash "$text_hash" --argjson indices "$selected" --slurpfile blocks "$blocks" ' {provisional_id:$id,text_sha256:$text_hash,candidates:[$indices[] as $i | $blocks[$i]],status:(if ($indices|length)==1 then "anchor_matched_unreviewed" elif ($indices|length)==0 then "missing" else "ambiguous" end)} '
done < "$keys"
