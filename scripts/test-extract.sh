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

# Known product without a semantic main: source-specific candidate only.
paras=''
for i in {1..10}; do paras="$paras<p>Clause $i</p>"; done
fixture "$tmp/play" "<html><body><nav>Outside</nav><div id='content'><h1>Google Play</h1><h2>Subscriptions</h2>$paras</div></body></html>"
jq '.source.id="google-play-us"' "$tmp/play/metadata.json" > "$tmp/play/meta.tmp"
mv "$tmp/play/meta.tmp" "$tmp/play/metadata.json"
bash scripts/extract.sh "$tmp/play"
bash scripts/segment.sh "$tmp/play"
grep -Fx "Subscriptions" "$tmp/play/segmented/text.txt"
! grep -F "Outside" "$tmp/play/segmented/text.txt"
fixture "$tmp/invalidplay" "<html><body><div id='content'><h1>Wrong page</h1>$paras</div></body></html>"
jq '.source.id="google-play-us"' "$tmp/invalidplay/metadata.json" > "$tmp/invalidplay/meta.tmp"
mv "$tmp/invalidplay/meta.tmp" "$tmp/invalidplay/metadata.json"
if bash scripts/extract.sh "$tmp/invalidplay"; then echo 'Unmatched product accepted' >&2; exit 1; fi
fixture "$tmp/chrome" '<html><body><div><nav>Outside</nav><section><h1>Chrome Terms</h1><p>AVC</p><p>Second.</p><p>Third.</p></section></div></body></html>'
jq '.source.id="chrome-terms"' "$tmp/chrome/metadata.json" > "$tmp/chrome/meta.tmp"
mv "$tmp/chrome/meta.tmp" "$tmp/chrome/metadata.json"
bash scripts/extract.sh "$tmp/chrome"
! grep -F "Outside" "$tmp/chrome/extracted/main.html"
fixture "$tmp/duplicateplay" "<html><body><div id='content'><h1>Google Play Subscriptions</h1>$paras</div><div id='content'><h1>Google Play Subscriptions</h1>$paras</div></body></html>"
jq '.source.id="google-play-us"' "$tmp/duplicateplay/metadata.json" > "$tmp/duplicateplay/meta.tmp"
mv "$tmp/duplicateplay/meta.tmp" "$tmp/duplicateplay/metadata.json"
if bash scripts/extract.sh "$tmp/duplicateplay"; then echo 'Duplicate product regions accepted' >&2; exit 1; fi
