#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 2 ]]
old=$1
new=$2
oldhash=$(jq -er .text_sha256 "$old/segmented/segmentation.json")
newhash=$(jq -er .text_sha256 "$new/segmented/segmentation.json")
for dir in "$old" "$new"; do
  bash scripts/verify-segmentation.sh "$dir" >&2
  hash=$(jq -er .text_sha256 "$dir/segmented/segmentation.json")
  [[ "$(sha256sum "$dir/segmented/text.txt" | cut -d' ' -f1)" == "$hash" ]]
done
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
# Keep the compared order and multiplicity; diff only digests, never raw prose.
for pair in "old:$old" "new:$new"; do
  kind=${pair%%:*}
  dir=${pair#*:}
  jq -r .sha256 "$dir/segmented/blocks.jsonl" > "$tmp/$kind.hashes"
  [[ $(wc -l < "$tmp/$kind.hashes") == "$(jq -er .block_count "$dir/segmented/segmentation.json")" ]]
  while IFS= read -r block; do
    start=$(jq -er .start_byte <<< "$block")
    end=$(jq -er .end_byte_exclusive <<< "$block")
    actual=$(dd if="$dir/segmented/text.txt" bs=1 skip="$start" count="$((end-start))" status=none | sha256sum | cut -d' ' -f1)
    [[ "$actual" == "$(jq -er .sha256 <<< "$block")" ]]
  done < "$dir/segmented/blocks.jsonl"
done
status=0
diff -U0 "$tmp/old.hashes" "$tmp/new.hashes" > "$tmp/diff" || status=$?
(( status <= 1 ))
# Hunk ranges use one-based line index in blocks.jsonl, not original ordinals.
grep '^@@ ' "$tmp/diff" > "$tmp/hunks" || [[ $? == 1 ]]
jq -cn --arg old_hash "$oldhash" --arg new_hash "$newhash" --slurpfile old "$old/segmented/blocks.jsonl" --slurpfile new "$new/segmented/blocks.jsonl" --rawfile hunks "$tmp/hunks" '
  ($old|group_by(.sha256)|map({key:.[0].sha256,value:length})|from_entries) as $oc |
  ($new|group_by(.sha256)|map({key:.[0].sha256,value:length})|from_entries) as $nc |
  (([$oc|keys[]]+[$nc|keys[]])|unique) as $keys |
  ([$keys[] as $k | [($oc[$k]//0),($nc[$k]//0)]|min]|add//0) as $common |
  {type:"privacy_block_diff",old_text_sha256:$old_hash,new_text_sha256:$new_hash,old_count:($old|length),new_count:($new|length),shared_digest_occurrences:$common,old_only_occurrences:(($old|length)-$common),new_only_occurrences:(($new|length)-$common),hunks:($hunks|split("\n")|map(select(length>0))),old_only:[$old[]|.sha256 as $h|select(($nc[$h]//0)==0)],new_only:[$new[]|.sha256 as $h|select(($oc[$h]//0)==0)],qualification:"Exact block digests and order comparison, not a semantic diff; duplicate digest multiplicity handled in counts."}'
