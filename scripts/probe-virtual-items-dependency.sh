#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
out=local-data/virtual-items-dependency
mkdir -p "$out"
dir=$(bash scripts/capture.sh youtube-paid-us)
bash scripts/extract.sh "$dir" >&2
bash scripts/segment.sh "$dir" >&2
hash=$(jq -er .text_sha256 "$dir/segmented/segmentation.json")
[[ "$hash" == "$(jq -er .parent_text_sha256 data/google/virtual-items-dependency-review-v1.json)" ]]
[[ "$(sha256sum "$dir/segmented/text.txt" | cut -d' ' -f1)" == "$hash" ]]
bash scripts/verify-capture.sh "$dir" >&2
meta="$dir/extracted/extraction.json"
main=$(jq -er .selector "$meta")
mainhash=$(jq -er .main_sha256 "$meta")
[[ "$(sha256sum "$dir/extracted/main.html" | cut -d' ' -f1)" == "$mainhash" ]]
[[ "$(jq -er .main_sha256 "$dir/segmented/segmentation.json")" == "$mainhash" ]]
xp() { xmllint --html --recover --nonet --xpath "$1" "$dir/body.html" 2>/dev/null; }
[[ "$(xp "count($main)")" == 1 ]]
xp "$main" > "$out/main.tmp"
cmp "$dir/extracted/main.html" "$out/main.tmp"
rm "$out/main.tmp"
query="($main)//a[@href and contains(translate(normalize-space(string(.)), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'virtual items policy') and not(ancestor-or-self::script or ancestor-or-self::style or ancestor-or-self::nav)]"
count=$(xp "count($query)")
[[ "$count" =~ ^[0-9]+$ ]] && (( count <= 50 ))
: > "$out/candidates.jsonl"
for ((i=1;i<=count;i++)); do
  node="($query)[$i]"
  href=$(xp "string($node/@href)")
  # Keep only a bounded HTTPS or relative link, not arbitrary embedded schemes.
  if [[ "$href" == https://* || "$href" == /* ]]; then
    jq -cn --arg href "$href" --arg xpath "$node" --arg hash "$hash" --arg main "$mainhash" '{type:"virtual_items_dependency_candidate",href:$href,xpath:$xpath,parent_text_sha256:$hash,parent_main_sha256:$main}' | tee -a "$out/candidates.jsonl"
  fi
done
jq -cn --arg hash "$hash" --slurpfile c "$out/candidates.jsonl" --argjson count "$count" '{type:"virtual_items_dependency_summary",parent_text_sha256:$hash,anchor_count:$count,distinct_hrefs:($c|map(.href)|unique),status:(if ($c|map(.href)|unique|length)==1 and ($c|length)==$count then "unique_href_candidate_not_retrieved" else "unresolved" end)}' | tee "$out/summary.json"
