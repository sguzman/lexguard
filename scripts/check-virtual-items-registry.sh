#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sed -nE 's/^[[:space:]]*[\[,]?[[:space:]]*entry "([^"]+)".*$/\1/p' Lexguard/Google/VirtualItemsObserved20261211.lean | LC_ALL=C sort > "$tmp/model"
jq -r '.records[].id' data/google/virtual-items-anchors-v1.json | LC_ALL=C sort > "$tmp/anchors"
cmp "$tmp/model" "$tmp/anchors"
[[ $(wc -l < "$tmp/model") == 22 && $(uniq "$tmp/model" | wc -l) == 22 ]]
jq -e --slurpfile s data/google/sources.json '. as $r | .effective_date==null and all(.records[]; (.all|length)>0) and all(.variant_sources[]; . as $id | any($s[0].sources[]; .id==$id and .version_date==null))' data/google/virtual-items-anchors-v1.json >/dev/null
