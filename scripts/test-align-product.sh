#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/segmented"
printf '%s\n' 'alpha beta' 'ALPHA gamma' 'beta only' > "$tmp/segmented/text.txt"
printf '%s\n' '{"ordinal":1}' '{"ordinal":2}' '{"ordinal":3}' > "$tmp/segmented/blocks.jsonl"
printf '%s\n' '{"source":{"id":"test"}}' > "$tmp/metadata.json"
hash=$(sha256sum "$tmp/segmented/text.txt" | cut -d' ' -f1)
jq -n --arg h "$hash" '{algorithm:"leaf-blocks-v2",text_sha256:$h}' > "$tmp/segmented/segmentation.json"
jq -n --arg h "$hash" '{sources:[{source:"test",text_sha256:$h,rules:[{id:"unique",all:["alpha","beta"]},{id:"ambiguous",all:["alpha"]},{id:"missing",all:["delta"]}]}]}' > "$tmp/reg.json"
bash scripts/align-product.sh "$tmp" "$tmp/reg.json" | jq -es 'map(.status)==["anchor_matched_unreviewed","ambiguous","missing"] and .[0].candidates[0].ordinal==1'
jq '.sources[0].text_sha256="stale"' "$tmp/reg.json" > "$tmp/stale.json"
bash scripts/align-product.sh "$tmp" "$tmp/stale.json" | jq -es 'all(.[];.status=="snapshot_changed" and .candidates==[])'
