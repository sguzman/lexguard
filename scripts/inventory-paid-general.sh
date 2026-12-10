#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 2 ]]
dir=$1
anchors=$2
reg=data/google/product-anchors-pilot.json
hash=$(jq -er .text_sha256 "$dir/segmented/segmentation.json")
expected=$(jq -er '.sources[]|select(.source=="youtube-paid-us")|.text_sha256' "$reg")
[[ $(jq -er .source.id "$dir/metadata.json") == youtube-paid-us ]]
[[ $(sha256sum "$dir/segmented/text.txt" | cut -d' ' -f1) == "$hash" ]]
# Never classify changed snapshots against stale anchors.
if [[ "$hash" != "$expected" ]]; then
  jq -cn --arg hash "$hash" '{status:"snapshot_changed",text_sha256:$hash}'
  exit 0
fi
jq -ce --arg hash "$hash" --rawfile raw "$dir/segmented/text.txt" --slurpfile blocks "$dir/segmented/blocks.jsonl" --slurpfile anchors "$anchors" '
  ($raw|split("\n")|if .[-1]=="" then .[:-1] else . end) as $lines |
  if ($lines|length)!=($blocks|length) then error("block count mismatch") else . end |
  [range(0;$lines|length) as $i | select($blocks[$i].tag=="h1" and ($lines[$i]|ascii_downcase|gsub("[[:space:]\u00a0]+";" ")|sub("^ ";"")|sub(" $";""))=="additional terms for youtube tv") | $i] as $start |
  if ($start|length)!=1 then error("first addendum boundary unresolved") else . end |
  if ($anchors|length)!=75 or ($anchors|map(.provisional_id)|unique|length)!=75 or any($anchors[];.text_sha256!=$hash or .source!="youtube-paid-us") then error("anchor set mismatch") else . end |
  if any($anchors[].candidates[];.ordinal >= $blocks[$start[0]].ordinal) then error("cross-product anchor") else . end |
  range(0;$start[0]) as $i |
  $blocks[$i] as $b |
  [$anchors[]|select(any(.candidates[];.id==$b.id))|{id:.provisional_id,status}] as $refs |
  {block:$b,text_sha256:$hash,refs:$refs,disposition:(if ($b.tag|test("^h[1-6]$")) then "heading_candidate" elif any($refs[];.status=="anchor_matched_unreviewed") then "unique_anchor_candidate" elif ($refs|length)>0 then "ambiguous_anchor_candidate" else "unmapped_requires_review" end)}
' "$reg"
