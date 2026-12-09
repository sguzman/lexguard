#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
fixture() {
  mkdir -p "$1"
  printf '%s' "$2" > "$1/body.html"
  IFS=$'\t' read -r hash size < <(cargo run --quiet --locked -- inspect "$1/body.html")
  jq -n --arg hash "$hash" --argjson size "$size" '{schema_version:1,source:{id:"fixture",url:"https://example.invalid/"},retrieved_at:"2026-01-01T00:00:00Z",sha256:$hash,bytes:$size,transport:{http_code:200,content_type:"text/html"},status:"captured_unreviewed"}' > "$1/metadata.json"
}
fixture "$tmp/valid" '<html><body><nav>Outside</nav><main><h1>Example</h1><p>Clause.</p></main></body></html>'
bash scripts/extract.sh "$tmp/valid"
grep -F 'Clause.' "$tmp/valid/extracted/main.html"
! grep -F 'Outside' "$tmp/valid/extracted/main.html"
fixture "$tmp/missing" '<html><body><p>No main.</p></body></html>'
if bash scripts/extract.sh "$tmp/missing"; then echo 'Missing main accepted' >&2; exit 1; fi
fixture "$tmp/duplicate" '<html><body><main>A</main><main>B</main></body></html>'
if bash scripts/extract.sh "$tmp/duplicate"; then echo 'Duplicate main accepted' >&2; exit 1; fi

fixture "$tmp/aria" '<html><body><nav>Outside</nav><div role="main"><h1>Title</h1><p>ARIA clause.</p></div></body></html>'
bash scripts/extract.sh "$tmp/aria"
grep -F 'ARIA clause.' "$tmp/aria/extracted/main.html"
fixture "$tmp/union" '<html><body><main role="main"><p>One region.</p></main></body></html>'
bash scripts/extract.sh "$tmp/union"
fixture "$tmp/ambiguous" '<html><body><main>A</main><div role="main">B</div></body></html>'
if bash scripts/extract.sh "$tmp/ambiguous"; then echo 'Ambiguous semantic main accepted' >&2; exit 1; fi
