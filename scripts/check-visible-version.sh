#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]]
dir=$1
id=$(jq -er .source.id "$dir/metadata.json")
marker=$(jq -er --arg id "$id" '.sources[]|select(.id==$id)|.expected_version_marker' data/google/sources.json)
hash=$(jq -er .text_sha256 "$dir/segmented/segmentation.json")
[[ "$(sha256sum "$dir/segmented/text.txt" | cut -d' ' -f1)" == "$hash" ]]
# Check the visible marker, not a date supplied by our own metadata.
if ! grep -Fq -- "$marker" "$dir/segmented/text.txt"; then
  echo "Expected visible version marker absent; capture not approved for version-specific use." >&2
  exit 1
fi
jq -cn --arg source "$id" --arg marker "$marker" --arg hash "$hash" '{source:$source,expected_marker:$marker,text_sha256:$hash,status:"visible_version_marker_matched_content_unreviewed"}'
