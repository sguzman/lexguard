#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# -ge 1 && $# -le 2 ]]
dir=$1
registry=${2:-data/google/youtube-addendum-anchors.json}
source=$(jq -er .source.id "$dir/metadata.json")
seg="$dir/segmented/segmentation.json"
textfile="$dir/segmented/text.txt"
blocks="$dir/segmented/blocks.jsonl"
[[ $(jq -er .algorithm "$seg") == leaf-blocks-v2 ]]
hash=$(jq -er .text_sha256 "$seg")
[[ $(sha256sum "$textfile" | cut -d' ' -f1) == "$hash" ]]
jq -ce --arg source "$source" --arg hash "$hash" --rawfile raw "$textfile" --slurpfile blocks "$blocks" '
  def norm: gsub("[[:space:]\u00a0]+";" ") | sub("^ ";"") | sub(" $";"") | ascii_downcase;
  . as $r |
  if $r.source != $source then error("unexpected source") else . end |
  ($raw | split("\n") | if .[-1]=="" then .[:-1] else . end | map(norm)) as $lines |
  if ($lines|length)!=($blocks|length) then error("block count mismatch") else . end |
  if ($r.rules|map(.id)|unique|length)!=($r.rules|length) then error("duplicate rule") else . end |
  (if $r.text_sha256 != $hash then [] else
    [$r.products[] as $p |
      {product:$p.id,starts:[range(0; $lines|length) as $i |
        select($blocks[$i].tag=="h1" and $lines[$i]==($p.heading|norm)) | $i]}] end) as $starts |
  (if ($starts|length)==($r.products|length) and all($starts[]; (.starts|length)==1)
    then ($starts|map({product,start:.starts[0]})|sort_by(.start)) else [] end) as $ranges |
  $r.rules[] as $rule |
  ($ranges|map(.product)|index($rule.product)) as $k |
  (if $k==null then [] else
    $ranges[$k].start as $start |
    ($ranges[$k+1].start // ($lines|length)) as $end |
    [range($start+1;$end) as $i |
      select($blocks[$i].tag|test("^h[1-6]$")|not) |
      select($blocks[$i].ordinal >= ($rule.min // 0) and $blocks[$i].ordinal <= ($rule.max // 1000000)) |
      $lines[$i] as $line |
      select(all($rule.all[]; . as $token | $line|contains($token|norm))) |
      $blocks[$i]]
    end) as $matches |
  {provisional_id:$rule.id,source:$source,product:$rule.product,declared_section:$rule.section,text_sha256:$hash,candidates:$matches,
   status:(if $r.text_sha256 != $hash then "snapshot_changed" elif $k==null then "product_boundary_unresolved" elif ($matches|length)==1 then "anchor_matched_unreviewed" elif ($matches|length)==0 then "missing" else "ambiguous" end)}
' "$registry"
