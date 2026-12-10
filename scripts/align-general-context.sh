#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]]
dir=$1
registry=data/google/general-expansion-context-v1.json
source=$(jq -er .source.id "$dir/metadata.json")
hash=$(jq -er .text_sha256 "$dir/segmented/segmentation.json")
[[ $(sha256sum "$dir/segmented/text.txt" | cut -d' ' -f1) == "$hash" ]]
jq -ce --arg source "$source" --arg hash "$hash" --rawfile raw "$dir/segmented/text.txt" --slurpfile blocks "$dir/segmented/blocks.jsonl" '
  [.sources[]|select(.source==$source)] as $ss |
  if ($ss|length)!=1 then error("unknown source") else . end |
  $ss[0] as $s |
  ($raw|split("\n")|if .[-1]=="" then .[:-1] else . end) as $lines |
  if ($lines|length)!=($blocks|length) then error("block count mismatch") else . end |
  $s.rules[] as $r |
  (if $s.text_sha256!=$hash then [] else
  [range(0;$blocks|length) as $i |
  select($blocks[$i].ordinal >= $r.min and $blocks[$i].ordinal <= $r.max) |
  ($lines[$i]|ascii_downcase) as $line |
  select(all($r.all[]; . as $token | if $r.exact then $line==($token|ascii_downcase) else $line|contains($token|ascii_downcase) end)) |
  $blocks[$i]] end) as $matches |
  {context_id:$r.id,source:$source,text_sha256:$hash,candidates:$matches,status:(if $s.text_sha256!=$hash then "snapshot_changed" elif ($matches|length)==1 then "anchor_matched_unreviewed" elif ($matches|length)==0 then "missing" else "ambiguous" end)}
' "$registry"
