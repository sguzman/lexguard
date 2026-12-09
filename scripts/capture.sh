#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $# == 1 ]] || { echo 'usage: capture.sh SOURCE_ID' >&2; exit 2; }
id=$1
cargo run --quiet --locked -- validate-id "$id"
source_record=$(jq -ce --arg id "$id" '[.sources[] | select(.id == $id)] | if length == 1 then .[0] else error("expected exactly one registered source") end' data/google/sources.json)
url=$(jq -er '.url | select(startswith("https://"))' <<<"$source_record")
root="local-data/captures/$id"
mkdir -p "$root"
tmp=$(mktemp -d "$root/.capture.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
started=$(date -u +%Y-%m-%dT%H:%M:%SZ)
curl --fail --silent --show-error --location --max-redirs 5 --connect-timeout 15 --max-time 120 --max-filesize 20000000 --proto '=https' --proto-redir '=https' --output "$tmp/body.html" --write-out '%{json}' "$url" > "$tmp/transport.json"
jq -e '.http_code == 200 and (.content_type | type == "string" and startswith("text/html"))' "$tmp/transport.json" >/dev/null
IFS=$'\t' read -r hash size < <(cargo run --quiet --locked -- inspect "$tmp/body.html")
[[ "$hash" =~ ^[0-9a-f]{64}$ && "$size" =~ ^[1-9][0-9]*$ ]]
finished=$(date -u +%Y-%m-%dT%H:%M:%SZ)
jq -n --argjson source "$source_record" --arg started "$started" --arg finished "$finished" --arg sha256 "$hash" --argjson size "$size" --slurpfile transport "$tmp/transport.json" '{schema_version:1,source:$source,started_at:$started,retrieved_at:$finished,sha256:$sha256,bytes:$size,transport:$transport[0],status:"captured_unreviewed"}' > "$tmp/metadata.json"
# Unique capture directories retain independent retrieval evidence even for identical bytes.
capture_id=$(basename "$tmp" | sed 's/^\.capture\.//')
dest="$root/${finished//:/-}-$hash-$capture_id"
mv -T --no-clobber "$tmp" "$dest"
[[ ! -d "$tmp" && -f "$dest/metadata.json" ]]
printf '%s\n' "$dest"
