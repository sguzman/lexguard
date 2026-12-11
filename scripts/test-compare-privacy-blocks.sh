#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
make_capture() {
  local dir=$1 body=$2 hash size
  mkdir -p "$dir"
  printf '<html><head><meta charset="UTF-8"></head><body><main>%s</main></body></html>' "$body" > "$dir/body.html"
  IFS=$'\t' read -r hash size < <(cargo run --quiet --locked -- inspect "$dir/body.html")
  jq -n --arg hash "$hash" --argjson size "$size" '{schema_version:1,source:{id:"fixture",url:"https://example.invalid/"},retrieved_at:"2026-01-01T00:00:00Z",sha256:$hash,bytes:$size,transport:{http_code:200,content_type:"text/html"},status:"captured_unreviewed"}' > "$dir/metadata.json"
  bash scripts/extract.sh "$dir" >&2
  bash scripts/segment.sh "$dir" >&2
}
make_capture "$tmp/old" '<p>Same</p><p>Repeat</p><p>Repeat</p><p>Old only</p>'
make_capture "$tmp/new" '<p>Same</p><p>Repeat</p><p>New only</p>'
bash scripts/compare-privacy-blocks.sh "$tmp/old" "$tmp/new" > "$tmp/diff.json"
jq -e '.old_count==4 and .new_count==3 and .shared_digest_occurrences==2 and .old_only_occurrences==2 and .new_only_occurrences==1 and (.old_only|length)==1 and (.new_only|length)==1 and (.hunks|length)>0' "$tmp/diff.json" >/dev/null
bash scripts/compare-privacy-blocks.sh "$tmp/old" "$tmp/old" > "$tmp/identical.json"
jq -e '.shared_digest_occurrences==4 and .old_only_occurrences==0 and .new_only_occurrences==0 and .hunks==[]' "$tmp/identical.json" >/dev/null
printf 'changed\n' >> "$tmp/new/segmented/text.txt"
if bash scripts/compare-privacy-blocks.sh "$tmp/old" "$tmp/new" > "$tmp/bad.json"; then
  echo "Accepted modified segmented text" >&2
  exit 1
fi
echo 'Historical digest comparison fixtures passed.'
