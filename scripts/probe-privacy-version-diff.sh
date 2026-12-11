#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
out=local-data/privacy-version-diff
mkdir -p "$out"
old=$(bash scripts/capture.sh google-us-privacy)
new=$(bash scripts/capture.sh google-us-privacy-20261210)
for dir in "$old" "$new"; do
  bash scripts/extract.sh "$dir" >&2
  bash scripts/segment.sh "$dir" >&2
  bash scripts/check-visible-version.sh "$dir" | tee -a "$out/version-evidence.jsonl"
  id=$(jq -er .source.id "$dir/metadata.json")
  jq -e --arg id "$id" --arg hash "$(jq -er .text_sha256 "$dir/segmented/segmentation.json")" 'any(.records[];.source_id==$id and .text_sha256==$hash)' data/google/general-source-capture-20261210-v2.json >/dev/null
  cp "$dir/segmented/blocks.jsonl" "$out/$id.blocks.jsonl"
done
bash scripts/compare-privacy-blocks.sh "$old" "$new" | tee "$out/diff.json"
# Report only lexical predicate results with hashed matching block metadata.
for dir in "$old" "$new"; do
  id=$(jq -er .source.id "$dir/metadata.json")
  jq -cn --arg source "$id" --arg hash "$(jq -er .text_sha256 "$dir/segmented/segmentation.json")" --rawfile raw "$dir/segmented/text.txt" --slurpfile blocks "$dir/segmented/blocks.jsonl" '
    ($raw|split("\n")|if .[-1]=="" then .[:-1] else . end) as $lines |
    if ($lines|length)!=($blocks|length) then error("block count mismatch") else . end |
    [{id:"review_request",all:["review","request","legal"]},{id:"overbroad_request",all:["overly broad","request"]},{id:"procedural_request",all:["proper","request","legal"]},{id:"disclosure_policy",all:["policies","disclosure","request"]}][] as $r |
    {type:"privacy_transition_predicate",source:$source,text_sha256:$hash,predicate:$r.id,candidates:[range(0;$blocks|length) as $i | ($lines[$i]|ascii_downcase) as $l | select(all($r.all[];. as $t|$l|contains($t))) | $blocks[$i]],qualification:"Lexical candidate only, not proof of statement addition/removal."}
  ' | tee -a "$out/predicates.jsonl"
done
