#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
printf 'abc' > "$tmp/body.html"
cat > "$tmp/metadata.json" <<'JSON'
{"schema_version":1,"source":{"id":"fixture","url":"https://example.invalid/"},"retrieved_at":"2026-01-01T00:00:00Z","sha256":"ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad","bytes":3,"transport":{"http_code":200,"content_type":"text/html"},"status":"captured_unreviewed"}
JSON
bash scripts/verify-capture.sh "$tmp"
printf 'abd' > "$tmp/body.html"
if bash scripts/verify-capture.sh "$tmp"; then
  echo "Tampered capture unexpectedly passed" >&2
  exit 1
fi
echo "Tampered capture correctly rejected."
