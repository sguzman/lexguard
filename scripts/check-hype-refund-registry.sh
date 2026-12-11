#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sed -nE 's/^[[:space:]]*[\[,]?[[:space:]]*entry "([^"]+)" "([^"]+)" "([^"]+)".*$/\1\t\2\t\3/p' Lexguard/Google/YouTubeHypeRefundObserved20261211.lean | LC_ALL=C sort > "$tmp/model"
jq -r '.sources[] as $s|$s.rules[]|[$s.source,$s.url,.id]|@tsv' data/google/youtube-hype-refund-anchors-v1.json | LC_ALL=C sort > "$tmp/anchors"
cmp "$tmp/model" "$tmp/anchors"
[[ $(wc -l < "$tmp/model") == 9 && $(uniq "$tmp/model" | wc -l) == 9 ]]
jq -e --slurpfile s data/google/sources.json '.effective_date==null and all(.sources[]; . as $r|any($s[0].sources[];.id==$r.source and .url==$r.url and .version_date==null) and all($r.rules[];(.all|length)>0))' data/google/youtube-hype-refund-anchors-v1.json >/dev/null
