#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
reg=data/google/general-expansion-anchors-v1.json
for spec in 'google-us-tos:TermsExpansion20260730:general-terms-expansion-v1:82' 'google-us-privacy-20261210:Privacy20261210:privacy-20261210-initial-review:112'; do
  IFS=: read -r id module review count <<< "$spec"
  sed -nE 's/^[[:space:]]*[\[,]?[[:space:]]*((Content20260730\.)?entry|definitionEntry) "([^"]+)".*$/\3/p' "Lexguard/Google/$module.lean" | LC_ALL=C sort > "$tmp/model"
  jq -r --arg id "$id" '.sources[]|select(.source==$id)|.rules[].id' "$reg" | LC_ALL=C sort > "$tmp/anchors"
  jq -r '.records[].id' "data/google/$review.json" | LC_ALL=C sort > "$tmp/review"
  cmp "$tmp/model" "$tmp/anchors"
  cmp "$tmp/model" "$tmp/review"
  [[ $(wc -l < "$tmp/model") == "$count" && $(uniq "$tmp/model" | wc -l) == "$count" ]]
done
jq -e --slurpfile c data/google/general-source-capture-20261210-v2.json 'all(.sources[]; . as $s | any($c[0].records[]; .source_id==$s.source and .text_sha256==$s.text_sha256) and all(.rules[]; (.all|length)>0 and .min>=1 and .max>=.min))' "$reg" >/dev/null
