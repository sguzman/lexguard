#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
id=${1:-youtube-virtual-items-viewers}
case "$id" in youtube-virtual-items-viewers|youtube-virtual-items-desktop|youtube-virtual-items-ios) ;; *) exit 2 ;; esac
out=local-data/virtual-items-target
mkdir -p "$out"
dir=$(bash scripts/capture.sh "$id")
bash scripts/verify-capture.sh "$dir"
bash scripts/extract.sh "$dir"
bash scripts/segment.sh "$dir"
cp "$dir/metadata.json" "$dir/extracted/extraction.json" "$dir/segmented/segmentation.json" "$dir/segmented/blocks.jsonl" "$out/"
# No date assumed. Emit candidate anchors only; retain no full prose in artifacts.
jq -cn --arg source "$id" --slurpfile registry data/google/virtual-items-anchors-v1.json --rawfile raw "$dir/segmented/text.txt" --slurpfile b "$dir/segmented/blocks.jsonl" --arg h "$(jq -er .text_sha256 "$dir/segmented/segmentation.json")" '
  ($raw|split("\n")|if .[-1]=="" then .[:-1] else . end) as $lines |
  if ($lines|length)!=($b|length) then error("block count mismatch") else . end |
  $registry[0].records[] as $r |
  {type:"virtual_items_target_candidate",source:$source,id:$r.id,text_sha256:$h,candidates:[range(0;$b|length) as $i | ($lines[$i]|ascii_downcase) as $l | select(all($r.all[];. as $t|$l|contains($t))) | $b[$i]],status:"unreviewed_candidate"}
' | tee "$out/candidates.jsonl"
