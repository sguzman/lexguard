#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/segmented"
printf '%s\n' 'Example heading' 'Example heading' 'Example heading' > "$tmp/segmented/text.txt"
printf '%s\n' '{"tag":"h3","ordinal":1}' '{"tag":"p","ordinal":2}' '{"tag":"h3","ordinal":3}' > "$tmp/segmented/blocks.jsonl"
printf '%s\n' '{"source":{"id":"test"}}' > "$tmp/metadata.json"
hash=$(sha256sum "$tmp/segmented/text.txt" | cut -d' ' -f1)
jq -n --arg h "$hash" '{algorithm:"leaf-blocks-v2",text_sha256:$h}' > "$tmp/segmented/segmentation.json"
jq -n --arg h "$hash" '{sources:[{source:"test",text_sha256:$h,rules:[{id:"test",tag:"h3",needle:"example heading",min:2,max:3,exact:true}]}]}' > "$tmp/registry.json"
bash scripts/align-refined.sh "$tmp" "$tmp/registry.json" | jq -e '.status=="anchor_matched_unreviewed" and .candidates[0].ordinal==3'
jq '.sources[0].text_sha256="stale"' "$tmp/registry.json" > "$tmp/stale.json"
bash scripts/align-refined.sh "$tmp" "$tmp/stale.json" | jq -e '.status=="snapshot_changed" and .candidates==[]'
