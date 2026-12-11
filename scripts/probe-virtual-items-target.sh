#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
out=local-data/virtual-items-target
mkdir -p "$out"
dir=$(bash scripts/capture.sh youtube-virtual-items-viewers)
bash scripts/verify-capture.sh "$dir"
bash scripts/extract.sh "$dir"
bash scripts/segment.sh "$dir"
cp "$dir/metadata.json" "$dir/extracted/extraction.json" "$dir/segmented/segmentation.json" "$dir/segmented/blocks.jsonl" "$out/"
# No date assumed. Emit candidate anchors only; retain no full prose in artifacts.
jq -cn --rawfile raw "$dir/segmented/text.txt" --slurpfile b "$dir/segmented/blocks.jsonl" --arg h "$(jq -er .text_sha256 "$dir/segmented/segmentation.json")" '
  ($raw|split("\n")|if .[-1]=="" then .[:-1] else . end) as $lines |
  if ($lines|length)!=($b|length) then error("block count mismatch") else . end |
  [{id:"title",all:["virtual items policy for viewers"]},{id:"eligibility",all:["18 years old","available locations"]},{id:"combined_caps",all:["2,000","8,000"]},{id:"balance_limit",all:["120,000"]},{id:"bonus_expiry",all:["bonus jewels","expiration"]},{id:"refund",all:["jewels are non-refundable"]},{id:"active_account",all:["active google account"]},{id:"payment_prohibition",all:["payment or monetary value"]}][] as $r |
  {type:"virtual_items_target_candidate",id:$r.id,text_sha256:$h,candidates:[range(0;$b|length) as $i | ($lines[$i]|ascii_downcase) as $l | select(all($r.all[];. as $t|$l|contains($t))) | $b[$i]],status:"unreviewed_candidate"}
' | tee "$out/candidates.jsonl"
