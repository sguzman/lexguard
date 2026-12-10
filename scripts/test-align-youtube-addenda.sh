#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/segmented"
printf '%s\n' 'Additional Terms for A' 'common alpha' 'Additional Terms for B' 'common beta' > "$tmp/segmented/text.txt"
printf '%s\n' '{"tag":"h1","ordinal":1}' '{"tag":"p","ordinal":2}' '{"tag":"h1","ordinal":3}' '{"tag":"p","ordinal":4}' > "$tmp/segmented/blocks.jsonl"
printf '%s\n' '{"source":{"id":"test"}}' > "$tmp/metadata.json"
hash=$(sha256sum "$tmp/segmented/text.txt" | cut -d' ' -f1)
jq -n --arg h "$hash" '{algorithm:"leaf-blocks-v2",text_sha256:$h}' > "$tmp/segmented/segmentation.json"
jq -n --arg h "$hash" '{source:"test",text_sha256:$h,products:[{id:"A",heading:"Additional Terms for A"},{id:"B",heading:"Additional Terms for B"}],rules:[{id:"a",product:"A",section:"1",all:["common"]},{id:"b",product:"B",section:"1",all:["common"]},{id:"wrong",product:"A",section:"1",all:["beta"]}]}' > "$tmp/reg.json"
bash scripts/align-youtube-addenda.sh "$tmp" "$tmp/reg.json" | jq -es 'map(.status)==["anchor_matched_unreviewed","anchor_matched_unreviewed","missing"] and .[0].candidates[0].ordinal==2 and .[1].candidates[0].ordinal==4'
jq '.products[1].heading="absent"' "$tmp/reg.json" > "$tmp/missing.json"
bash scripts/align-youtube-addenda.sh "$tmp" "$tmp/missing.json" | jq -es 'all(.[];.status=="product_boundary_unresolved" and .candidates==[])'
jq '.text_sha256="stale"' "$tmp/reg.json" > "$tmp/stale.json"
bash scripts/align-youtube-addenda.sh "$tmp" "$tmp/stale.json" | jq -es 'all(.[];.status=="snapshot_changed" and .candidates==[])'
# Compare registry IDs and declared locators to Lean source, not paraphrase text.
for file in Lexguard/Google/{SundayTicket,YouTubeTV,Primetime,Premium}20260211.lean; do
  sed -nE 's/^[[:space:]]*[\[,]?[[:space:]]*(entry|scopedEntry) "([^"]+)" "([^"]+) \/ ([^"]+)".*$/\2\t\3\t\4/p' "$file"
done | LC_ALL=C sort > "$tmp/lean.tsv"
jq -r '.rules[]|[.id,.product,.section]|@tsv' data/google/youtube-addendum-anchors.json | LC_ALL=C sort > "$tmp/registry.tsv"
cmp "$tmp/lean.tsv" "$tmp/registry.tsv"
[[ $(wc -l < "$tmp/registry.tsv") == 94 ]]

# Observed ordinal refinement cannot override product boundary.
jq '.rules[0].min=4 | .rules[0].max=4' "$tmp/reg.json" > "$tmp/wrong-bound.json"
bash scripts/align-youtube-addenda.sh "$tmp" "$tmp/wrong-bound.json" | jq -es '.[0].status=="missing" and .[1].status=="anchor_matched_unreviewed"'
jq '.rules[0].min=2 | .rules[0].max=2' "$tmp/reg.json" > "$tmp/right-bound.json"
bash scripts/align-youtube-addenda.sh "$tmp" "$tmp/right-bound.json" | jq -es '.[0].status=="anchor_matched_unreviewed" and .[0].candidates[0].ordinal==2'
