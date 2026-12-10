#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sed -nE 's/^[[:space:]]*[\[,]?[[:space:]]*(entry|scopedEntry) "([^"]+)" "([^"]+)".*$/\2/p' Lexguard/Google/YouTubePaid20260211.lean | LC_ALL=C sort > "$tmp/lean"
jq -r '.sources[]|select(.source=="youtube-paid-us")|.rules[].id' data/google/product-anchors-pilot.json | LC_ALL=C sort > "$tmp/registry"
jq -r '.records[].id' data/google/paid-general-triage-v1.json | LC_ALL=C sort > "$tmp/triage"
cmp "$tmp/lean" "$tmp/registry"
cmp "$tmp/lean" "$tmp/triage"
[[ $(wc -l < "$tmp/lean") == 75 ]]
[[ $(uniq "$tmp/lean" | wc -l) == 75 ]]
jq -e '.sources[]|select(.source=="youtube-paid-us")|all(.rules[]; .min>=1 and .max<=84 and .min<=.max and (.all|length)>0)' data/google/product-anchors-pilot.json
