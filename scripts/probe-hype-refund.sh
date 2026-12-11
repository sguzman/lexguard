#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
reg=data/google/youtube-hype-refund-anchors-v1.json
out=local-data/hype-refund
mkdir -p "$out"
status=0
probe_one() (
  set -euo pipefail
  id=$1
  dest="$out/$id"
  mkdir -p "$dest"
  dir=$(bash scripts/capture.sh "$id")
  bash scripts/verify-capture.sh "$dir"
  bash scripts/extract.sh "$dir"
  bash scripts/segment.sh "$dir"
  cp "$dir/metadata.json" "$dir/extracted/extraction.json" "$dir/segmented/segmentation.json" "$dir/segmented/blocks.jsonl" "$dest/"
  hash=$(jq -er .text_sha256 "$dir/segmented/segmentation.json")
  [[ "$(sha256sum "$dir/segmented/text.txt" | cut -d' ' -f1)" == "$hash" ]]
  jq -cn --arg source "$id" --arg hash "$hash" --slurpfile registry "$reg" --rawfile raw "$dir/segmented/text.txt" --slurpfile b "$dir/segmented/blocks.jsonl" '
    ($raw|split("\n")|if .[-1]=="" then .[:-1] else . end) as $lines |
    if ($lines|length)!=($b|length) then error("block count mismatch") else . end |
    $registry[0].sources[]|select(.source==$source)|.rules[] as $r |
    [range(0;$b|length) as $i | ($lines[$i]|ascii_downcase) as $l | select(all($r.all[];. as $t|$l|contains($t))) | $b[$i]] as $m |
    {type:"hype_refund_candidate",source:$source,id:$r.id,text_sha256:$hash,candidates:$m,status:(if ($m|length)==1 then "unique_candidate_unreviewed" elif ($m|length)==0 then "missing" else "ambiguous" end)}
  ' | tee "$dest/candidates.jsonl"
)
if [[ $# == 2 && "$1" == --one ]]; then
  probe_one "$2"
  exit $?
fi
[[ $# == 0 ]]
# Run in separate shell process so failures cannot disable errexit inside probe.
while IFS= read -r id; do
  bash scripts/probe-hype-refund.sh --one "$id" || status=1
done < <(jq -r '.sources[].source' "$reg")
exit "$status"
