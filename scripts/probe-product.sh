#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]]
id=$1
mkdir -p local-data/product-probe
out=local-data/product-probe
stage() {
  jq -cn --arg id "$id" --arg stage "$1" --arg status "$2" '{source_id:$id,stage:$stage,status:$status}' | tee -a "$out/stages.jsonl"
}
if ! dir=$(bash scripts/capture.sh "$id"); then
  stage capture failed
  exit 1
fi
bash scripts/verify-capture.sh "$dir"
jq '{source,retrieved_at,sha256,bytes,status,transport:{http_code:.transport.http_code,content_type:.transport.content_type,url_effective:.transport.url_effective}}' "$dir/metadata.json" > "$out/metadata.json"
jq -c . "$out/metadata.json"
stage capture verified
if ! bash scripts/extract.sh "$dir"; then
  stage extraction unresolved
  exit 1
fi
cp "$dir/extracted/extraction.json" "$out/"
stage extraction candidate
if ! bash scripts/segment.sh "$dir"; then
  stage segmentation failed
  exit 1
fi
cp "$dir/segmented/segmentation.json" "$dir/segmented/blocks.jsonl" "$out/"
stage segmentation candidate
if [[ "$id" == google-us-privacy-20261210 ]]; then
  bash scripts/check-visible-version.sh "$dir" | tee "$out/version-evidence.json"
fi

if jq -e --arg id "$id" '.sources | any(.source==$id)' data/google/product-anchors-pilot.json >/dev/null; then
  bash scripts/align-product.sh "$dir" > "$out/anchors.jsonl"
  cat "$out/anchors.jsonl"
fi

if [[ "$id" == youtube-paid-us ]]; then
  bash scripts/align-youtube-addenda.sh "$dir" > "$out/addendum-anchors.jsonl"
  cat "$out/addendum-anchors.jsonl"
  bash scripts/inventory-paid-general.sh "$dir" "$out/anchors.jsonl" > "$out/general-block-inventory.jsonl"
  cat "$out/general-block-inventory.jsonl"
fi
