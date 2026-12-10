#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 3 ]]
dir=$1
primary=$2
context=$3
source=$(jq -er .source.id "$dir/metadata.json")
hash=$(jq -er .text_sha256 "$dir/segmented/segmentation.json")
[[ "$(sha256sum "$dir/segmented/text.txt" | cut -d' ' -f1)" == "$hash" ]]
jq -cn --arg source "$source" --arg hash "$hash" --slurpfile p "$primary" --slurpfile c "$context" --slurpfile b "$dir/segmented/blocks.jsonl" '
  if any(($p+$c)[]; .source!=$source or .text_sha256!=$hash) then error("anchor metadata mismatch") else . end |
  if any(($p+$c)[].candidates[]; . as $r| all($b[]; .!=$r)) then error("candidate not in capture") else . end |
  $b[] as $block |
  [$p[]|select(any(.candidates[];.id==$block.id))|{id:.provisional_id,status}] as $ps |
  [$c[]|select(any(.candidates[];.id==$block.id))|{id:.context_id,status}] as $cs |
  {inventory_source:$source,text_sha256:$hash,block:$block,primary_refs:$ps,context_refs:$cs,disposition:(if ($block.tag|test("^h[1-6]$")) then "heading_candidate" elif any(($ps+$cs)[];.status=="anchor_matched_unreviewed") then "unique_candidate_link" elif ($ps+$cs|length)>0 then "ambiguous_candidate_link" else "unmapped_requires_review" end)}
'
