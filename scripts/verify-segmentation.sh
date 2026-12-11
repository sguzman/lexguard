#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
[[ $# == 1 ]]
dir=$1
seg="$dir/segmented/segmentation.json"
blocks="$dir/segmented/blocks.jsonl"
txt="$dir/segmented/text.txt"
ext="$dir/extracted/extraction.json"
bash scripts/verify-capture.sh "$dir" >&2
raw=$(jq -er .sha256 "$dir/metadata.json")
main=$(sha256sum "$dir/extracted/main.html" | cut -d' ' -f1)
hash=$(sha256sum "$txt" | cut -d' ' -f1)
bytes=$(wc -c < "$txt")
jq -e --arg raw "$raw" --arg main "$main" --argjson bytes "$(wc -c < "$dir/extracted/main.html")" '
  .raw_sha256==$raw and .main_sha256==$main and .main_bytes==$bytes
' "$ext" >/dev/null
jq -e --arg raw "$raw" --arg main "$main" --arg hash "$hash" --argjson bytes "$bytes" '
  .algorithm=="leaf-blocks-v2" and .raw_sha256==$raw and .main_sha256==$main and .text_sha256==$hash and .text_bytes==$bytes and
  (.block_count|type)=="number" and .block_count>0 and .block_count==(.block_count|floor) and
  (.candidate_count|type)=="number" and .candidate_count>=.block_count and .candidate_count<=5000 and .candidate_count==(.candidate_count|floor)
' "$seg" >/dev/null
count=$(jq -er .block_count "$seg")
candidate=$(jq -er .candidate_count "$seg")
# Validate one metadata record per nonempty UTF-8 line, in byte order.
# ordinals may skip empty DOM leaves but must strictly increase.
jq -es --argjson n "$count" --argjson c "$candidate" --argjson bytes "$bytes" '
  length==$n and (map(.id)|unique|length)==$n and
  all(.[]; (.ordinal|type)=="number" and .ordinal==(.ordinal|floor) and .ordinal>=1 and .ordinal<=$c and
    (.tag|test("^(h[1-6]|p|li|td|th|blockquote)$")) and
    (.sha256|test("^[0-9a-f]{64}$")) and .id==("block-"+(.ordinal|tostring)+"-"+.sha256) and
    (.start_byte|type)=="number" and .start_byte==(.start_byte|floor) and .start_byte>=0 and
    (.end_byte_exclusive|type)=="number" and .end_byte_exclusive==(.end_byte_exclusive|floor) and .end_byte_exclusive>.start_byte and
    .status=="unreviewed") and
  .[0].start_byte==0 and .[-1].end_byte_exclusive+1==$bytes
' "$blocks" >/dev/null
# jq range checks without reading input again.
jq -es ' . as $b | all(range(1;length); . as $i | $b[$i].ordinal>$b[$i-1].ordinal and $b[$i].start_byte==$b[$i-1].end_byte_exclusive+1)' "$blocks" >/dev/null
exec 3< "$txt"
while IFS= read -r record; do
  IFS= read -r line <&3
  [[ -n "$line" ]]
  IFS=$'\t' read -r start end expected < <(jq -r '[.start_byte,.end_byte_exclusive,.sha256]|@tsv' <<< "$record")
  [[ ${#line} == "$((end-start))" ]]
  actual=$(printf '%s' "$line" | sha256sum | cut -d' ' -f1)
  [[ "$actual" == "$expected" ]]
done < "$blocks"
if IFS= read -r extra <&3 || [[ -n "$extra" ]]; then exit 1; fi
exec 3<&-
jq -cn --arg hash "$hash" --argjson n "$count" '{type:"segmentation_integrity",text_sha256:$hash,block_count:$n,status:"byte_offsets_and_block_hashes_verified"}'
