#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]] || { echo 'usage: verify-capture.sh DIRECTORY' >&2; exit 2; }
dir=$1
[[ -f "$dir/body.html" && -f "$dir/metadata.json" ]]
IFS=$'\t' read -r hash size < <(cargo run --quiet --locked -- inspect "$dir/body.html")
jq -e --arg hash "$hash" --argjson size "$size" '
  .schema_version == 1 and .sha256 == $hash and .bytes == $size
  and .status == "captured_unreviewed"
  and (.source.id | type == "string")
  and (.source.url | type == "string" and startswith("https://"))
  and (.retrieved_at | type == "string")
  and (.transport.http_code == 200)
  and (.transport.content_type | type == "string" and startswith("text/html"))
' "$dir/metadata.json" >/dev/null
echo "Capture byte integrity verified; locale, version and content still require review."
