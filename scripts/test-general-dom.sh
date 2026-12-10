#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf '%s' '<html><head><meta charset="UTF-8"></head><body><main><h1>Title</h1><ul><li>Shared introduction <p>Leaf one</p><p>Leaf two</p></li></ul><p>Duplicate example</p><p>Duplicate example</p><nav><p>Hidden example</p></nav></main></body></html>' > "$tmp/body.html"
IFS=$'\t' read -r hash size < <(cargo run --quiet --locked -- inspect "$tmp/body.html")
jq -n --arg hash "$hash" --argjson size "$size" '{schema_version:1,source:{id:"fixture",url:"https://example.invalid/"},retrieved_at:"2026-01-01T00:00:00Z",sha256:$hash,bytes:$size,transport:{http_code:200,content_type:"text/html"},status:"captured_unreviewed"}' > "$tmp/metadata.json"
bash scripts/extract.sh "$tmp"
bash scripts/segment.sh "$tmp"
jq -n --arg main "$(jq -r .main_sha256 "$tmp/extracted/extraction.json")" --arg text "$(jq -r .text_sha256 "$tmp/segmented/segmentation.json")" '{source:"fixture",main_sha256:$main,text_sha256:$text,rules:[{id:"shared",all:["shared introduction"]},{id:"duplicate",all:["duplicate example"]},{id:"absent",all:["unavailable phrase"]}]}' > "$tmp/registry.json"
bash scripts/align-general-dom.sh "$tmp" "$tmp/registry.json" > "$tmp/results"
jq -es 'length==3 and .[0].status=="dom_candidate_matched_unreviewed" and .[0].candidates[0].tag=="li" and .[1].status=="ambiguous" and .[2].status=="missing"' "$tmp/results" >/dev/null
jq '.text_sha256="wrong"' "$tmp/registry.json" > "$tmp/changed.json"
bash scripts/align-general-dom.sh "$tmp" "$tmp/changed.json" > "$tmp/changed-results"
jq -es 'length==3 and all(.[];.status=="snapshot_changed" and .candidates==[])' "$tmp/changed-results" >/dev/null
jq '.rules=[{id:"direct",node_type:"text",all:["shared introduction"]}]' "$tmp/registry.json" > "$tmp/direct.json"
bash scripts/align-general-dom.sh "$tmp" "$tmp/direct.json" > "$tmp/direct-results"
jq -es 'length==1 and .[0].status=="dom_candidate_matched_unreviewed" and .[0].candidates[0].tag=="#text" and .[0].candidates[0].text_bytes<40' "$tmp/direct-results" >/dev/null
# Inventory on the same fixture: empty anchor sets must not invent coverage.
: > "$tmp/empty"
bash scripts/inventory-general-expansion.sh "$tmp" "$tmp/empty" "$tmp/empty" > "$tmp/inventory"
jq -es 'length==5 and (map(select(.disposition=="heading_candidate"))|length)==1 and (map(select(.disposition=="unmapped_requires_review"))|length)==4' "$tmp/inventory" >/dev/null
echo 'Supplemental DOM evidence and leaf inventory fixture checks passed.'
