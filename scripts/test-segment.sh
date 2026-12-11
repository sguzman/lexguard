#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
printf '%s' '<html><head><meta charset="UTF-8"></head><body><main><h1>Title</h1><p>One <b>two</b> &amp; three.</p><p>café</p><ul><li>Nested <p>Leaf.</p></li></ul></main></body></html>' > "$tmp/body.html"
IFS=$'\t' read -r hash size < <(cargo run --quiet --locked -- inspect "$tmp/body.html")
jq -n --arg hash "$hash" --argjson size "$size" '{schema_version:1,source:{id:"fixture",url:"https://example.invalid/"},retrieved_at:"2026-01-01T00:00:00Z",sha256:$hash,bytes:$size,transport:{http_code:200,content_type:"text/html"},status:"captured_unreviewed"}' > "$tmp/metadata.json"
bash scripts/extract.sh "$tmp"
bash scripts/segment.sh "$tmp"
printf 'Title\nOne two & three.\ncafé\nLeaf.\n' > "$tmp/expected.txt"
cmp "$tmp/expected.txt" "$tmp/segmented/text.txt"
jq -es 'length==4 and .[0].start_byte==0 and .[0].end_byte_exclusive==5 and .[1].start_byte==6 and .[2].end_byte_exclusive-.[2].start_byte==5' "$tmp/segmented/blocks.jsonl" >/dev/null
while IFS= read -r block; do
  start=$(jq -r .start_byte <<<"$block")
  end=$(jq -r .end_byte_exclusive <<<"$block")
  actual=$(dd if="$tmp/segmented/text.txt" bs=1 skip="$start" count="$((end-start))" status=none | sha256sum | cut -d' ' -f1)
  [[ "$actual" == "$(jq -r .sha256 <<<"$block")" ]]
done < "$tmp/segmented/blocks.jsonl"
echo 'Segment offsets and hashes verified.'

# Verify full integrity and reject isolated metadata mutations without modifying text.
bash scripts/verify-segmentation.sh "$tmp"
cp "$tmp/segmented/blocks.jsonl" "$tmp/original.jsonl"
for mutation in '.[1].start_byte+=1' '.[1].ordinal=.[0].ordinal' '.[1].id=.[0].id' '.[1].sha256=("0"*64)' '.[1].tag="div"' '.[1].end_byte_exclusive+=1'; do
  jq -cs "$mutation | .[]" "$tmp/original.jsonl" > "$tmp/segmented/blocks.jsonl"
  if bash scripts/verify-segmentation.sh "$tmp" >/dev/null 2>&1; then
    echo "Accepted invalid block metadata: $mutation" >&2
    exit 1
  fi
done
cp "$tmp/original.jsonl" "$tmp/segmented/blocks.jsonl"
bash scripts/verify-segmentation.sh "$tmp"
echo 'Six malformed block metadata fixtures rejected.'
