#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# -ge 1 && $# -le 2 ]]
dir=$1
registry=${2:-data/google/refined-anchors.json}
source=$(jq -er .source.id "$dir/metadata.json")
seg="$dir/segmented/segmentation.json"
textfile="$dir/segmented/text.txt"
blocks="$dir/segmented/blocks.jsonl"
[[ $(jq -er .algorithm "$seg") == leaf-blocks-v2 ]]
hash=$(jq -er .text_sha256 "$seg")
[[ $(sha256sum "$textfile" | cut -d' ' -f1) == "$hash" ]]
jq -ce --arg source "$source" --arg hash "$hash" --rawfile raw "$textfile" --slurpfile blocks "$blocks" '
  [.sources[] | select(.source==$source)] as $sources |
  if ($sources|length)!=1 then error("unknown or duplicate source") else
    $sources[0] as $s |
    ($raw | split("\n") | if .[-1]=="" then .[:-1] else . end) as $lines |
    if ($lines|length)!=($blocks|length) then error("block count mismatch") else
      $s.rules[] as $r |
      (if $s.text_sha256 != $hash then [] else
        [range(0; $blocks|length) as $i |
          $blocks[$i] as $b |
          select($b.tag==$r.tag and $b.ordinal >= $r.min and $b.ordinal <= $r.max) |
          select(($lines[$i]|ascii_downcase) as $line |
            ($r.needle|ascii_downcase) as $needle |
            if $r.exact then $line==$needle else $line|contains($needle) end) |
          $b] end) as $matches |
      {provisional_id:$r.id,text_sha256:$hash,candidates:$matches,
       status:(if $s.text_sha256 != $hash then "snapshot_changed" elif ($matches|length)==1 then "anchor_matched_unreviewed" elif ($matches|length)==0 then "missing" else "ambiguous" end)}
    end
  end
' "$registry"
