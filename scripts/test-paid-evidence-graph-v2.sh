#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
reg=data/google/paid-general-evidence-graph-v2.json
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
bash scripts/check-paid-evidence-graph-v2.sh "$reg"
jq '.records[0].primary.ordinal=999' "$reg" > "$tmp/bad-primary.json"
if bash scripts/check-paid-evidence-graph-v2.sh "$tmp/bad-primary.json"; then exit 1; fi
jq '(.records[]|select(.id=="paid-illegal").additional)=[]' "$reg" > "$tmp/bad-scope.json"
if bash scripts/check-paid-evidence-graph-v2.sh "$tmp/bad-scope.json"; then exit 1; fi
jq '.blocks[0].block.sha256="bad"' "$reg" > "$tmp/bad-block.json"
if bash scripts/check-paid-evidence-graph-v2.sh "$tmp/bad-block.json"; then exit 1; fi
jq '.resolved_prior_gaps[0].resolution_ids=["nonexistent"]' "$reg" > "$tmp/bad-resolution.json"
if bash scripts/check-paid-evidence-graph-v2.sh "$tmp/bad-resolution.json"; then exit 1; fi
