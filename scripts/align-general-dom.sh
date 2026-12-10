#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
[[ $# -ge 1 && $# -le 2 ]]
dir=$1
registry=${2:-data/google/general-tos-dom-anchors-v1.json}
source=$(jq -er .source.id "$dir/metadata.json")
[[ "$(jq -er .source "$registry")" == "$source" ]]
bash scripts/verify-capture.sh "$dir" >&2
meta="$dir/extracted/extraction.json"
seg="$dir/segmented/segmentation.json"
region="$dir/extracted/main.html"
rawhash=$(jq -er .sha256 "$dir/metadata.json")
mainhash=$(jq -er .main_sha256 "$meta")
texthash=$(jq -er .text_sha256 "$seg")
[[ "$(sha256sum "$region" | cut -d' ' -f1)" == "$mainhash" ]]
[[ "$(sha256sum "$dir/segmented/text.txt" | cut -d' ' -f1)" == "$texthash" ]]
[[ "$(jq -er .raw_sha256 "$meta")" == "$rawhash" && "$(jq -er .raw_sha256 "$seg")" == "$rawhash" && "$(jq -er .main_sha256 "$seg")" == "$mainhash" ]]
main=$(jq -er .selector "$meta")
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
xp() { xmllint --html --recover --nonet --xpath "$1" "$dir/body.html" 2>>"$tmp/parser.log"; }
[[ "$(xp "count($main)")" == 1 ]]
xp "$main" > "$tmp/main"
cmp "$region" "$tmp/main"
while IFS= read -r rule; do
  id=$(jq -er .id <<< "$rule")
  if [[ "$mainhash" != "$(jq -er .main_sha256 "$registry")" || "$texthash" != "$(jq -er .text_sha256 "$registry")" ]]; then
    jq -cn --arg id "$id" --arg source "$source" --arg h "$texthash" --arg m "$mainhash" '{dom_id:$id,source:$source,text_sha256:$h,main_sha256:$m,status:"snapshot_changed",candidates:[]}'
    continue
  fi
  # ASCII-only token registry makes XPath string interpolation unambiguous.
  jq -e '.all|length>0 and all(.[];type=="string" and test("^[a-z0-9 ,.-]+$"))' <<<"$rule" >/dev/null
  pred="not(ancestor-or-self::script or ancestor-or-self::style or ancestor-or-self::nav or ancestor-or-self::*[@hidden or @aria-hidden='true'])"
  while IFS= read -r token; do
    pred="$pred and contains(translate(normalize-space(string(.)), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '$token')"
  done < <(jq -r '.all[]' <<<"$rule")
  kind=$(jq -r '.node_type // "element"' <<< "$rule")
  case "$kind" in
    element) query="($main)//*[$pred and not(descendant::*[$pred])]" ;;
    text) query="($main)//text()[$pred]" ;;
    *) echo "Unsupported DOM node type" >&2; exit 1 ;;
  esac
  count=$(xp "count($query)")
  [[ "$count" =~ ^[0-9]+$ ]] && (( count <= 100 ))
  : > "$tmp/candidates"
  for ((i=1; i<=count; i++)); do
    node="($query)[$i]"
    if [[ "$kind" == text ]]; then tag="#text"; else tag=$(xp "name($node)"); fi
    xp "normalize-space(string($node))" > "$tmp/text"
    bytes=$(wc -c < "$tmp/text")
    sha=$(sha256sum "$tmp/text" | cut -d' ' -f1)
    jq -cn --arg tag "$tag" --arg sha "$sha" --arg xpath "$node" --argjson bytes "$bytes" --argjson index "$i" '{tag:$tag,text_sha256:$sha,text_bytes:$bytes,xpath:$xpath,candidate_index:$index}' >> "$tmp/candidates"
  done
  jq -cn --arg id "$id" --arg source "$source" --arg h "$texthash" --arg m "$mainhash" --arg raw "$rawhash" --slurpfile c "$tmp/candidates" '{dom_id:$id,source:$source,text_sha256:$h,main_sha256:$m,raw_sha256:$raw,candidates:$c,status:(if ($c|length)==0 then "missing" elif ($c|length)>1 then "ambiguous" elif $c[0].text_bytes>4096 then "oversized_context" else "dom_candidate_matched_unreviewed" end)}'
done < <(jq -c '.rules[]' "$registry")
