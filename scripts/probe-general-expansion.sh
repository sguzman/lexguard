#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]]
id=$1
[[ "$id" == google-us-tos || "$id" == google-us-privacy-20261210 ]]
dir=$(bash scripts/capture.sh "$id")
bash scripts/verify-capture.sh "$dir"
bash scripts/extract.sh "$dir"
bash scripts/segment.sh "$dir"
out=local-data/general-expansion
mkdir -p "$out"
cp "$dir/segmented/segmentation.json" "$dir/segmented/blocks.jsonl" "$out/"
if [[ "$id" == google-us-privacy-20261210 ]]; then
  bash scripts/check-visible-version.sh "$dir" | tee "$out/version-evidence.json"
fi
bash scripts/align-product.sh "$dir" data/google/general-expansion-anchors-v1.json | tee "$out/anchors.jsonl"
jq -cn --slurpfile a "$out/anchors.jsonl" '{type:"general_expansion_summary",count:($a|length),statuses:($a|group_by(.status)|map({key:.[0].status,value:length})|from_entries)}'
bash scripts/align-general-context.sh "$dir" | tee "$out/context-anchors.jsonl"
