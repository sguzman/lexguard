#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# -ge 1 && $# -le 2 ]]
dir=$1
registry=${2:-data/google/product-anchors-pilot.json}
source=$(jq -er .source.id "$dir/metadata.json")
seg="$dir/segmented/segmentation.json"
textfile="$dir/segmented/text.txt"
blocks="$dir/segmented/blocks.jsonl"
[[ $(jq -er .algorithm "$seg") == leaf-blocks-v2 ]]
hash=$(jq -er .text_sha256 "$seg")
[[ $(sha256sum "$textfile" | cut -d' ' -f1) == "$hash" ]]
jq -ce --arg source "$source" --arg hash "$hash" --rawfile raw "$textfile" --slurpfile blocks "$blocks" '
  [.sources[] | select(.source==$source)] as $ss |
  if ($ss|length)!=1 then error("unknown source") else
  $ss[0] as $s |
  ($raw | split("\n") | if .[-1]=="" then .[:-1] else . end) as $lines |
  if ($lines|length)!=($blocks|length) then error("block count mismatch") else
  $s.rules[] as $r |
  (if $s.text_sha256 != $hash then [] else
  [range(0; $blocks|length) as $i |
    select(($blocks[$i].ordinal >= ($r.min // 0)) and ($blocks[$i].ordinal <= ($r.max // 1000000))) |
    ($lines[$i]|ascii_downcase) as $line |
    select(all($r.all[]; . as $token | $line|contains($token|ascii_downcase))) |
    $blocks[$i]] end) as $matches |
  {provisional_id:$r.id,source:$source,text_sha256:$hash,candidates:$matches,
   status:(if $s.text_sha256 != $hash then "snapshot_changed" elif ($matches|length)==1 then "anchor_matched_unreviewed" elif ($matches|length)==0 then "missing" else "ambiguous" end)}
  end end
' "$registry"
