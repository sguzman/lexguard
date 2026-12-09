#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]]
dir=$(bash scripts/capture.sh "$1")
bash scripts/verify-capture.sh "$dir"
mkdir -p local-data/probe
jq '{schema_version,source,started_at,retrieved_at,sha256,bytes,status,transport:{http_code:.transport.http_code,content_type:.transport.content_type,url_effective:.transport.url_effective}}' "$dir/metadata.json" > local-data/probe/metadata.json
jq -c . local-data/probe/metadata.json
# No raw Google HTML uploaded. Captured bytes are ephemeral on CI.

# Record structured extraction evidence separately from successful acquisition.
bash scripts/extract.sh "$dir"
cp "$dir/extracted/extraction.json" local-data/probe/extraction.json

bash scripts/segment.sh "$dir"
cp "$dir/segmented/segmentation.json" local-data/probe/segmentation.json
cp "$dir/segmented/blocks.jsonl" local-data/probe/blocks.jsonl

if [[ "$1" == google-us-tos ]]; then
  bash scripts/align-pilot.sh "$dir" > local-data/probe/pilot-alignment.jsonl
  [[ $(wc -l < local-data/probe/pilot-alignment.jsonl) == 4 ]]
  cat local-data/probe/pilot-alignment.jsonl
fi

bash scripts/align-expanded.sh "$dir" > local-data/probe/expanded-alignment.jsonl
cat local-data/probe/expanded-alignment.jsonl

bash scripts/align-refined.sh "$dir" > local-data/probe/refined-alignment.jsonl
cat local-data/probe/refined-alignment.jsonl
