#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
jq -e --slurpfile b data/google/privacy-20261210-block-inventory-v1.json --slurpfile p data/google/general-expansion-anchors-v1.json --slurpfile c data/google/general-expansion-context-v1.json '
  . as $t |
  ($b[0].records|map(.block)|sort_by(.ordinal))==($t.records|map(.block)|sort_by(.ordinal)) and
  ($t.records|length)==471 and ($t.records|map(.block.id)|unique|length)==471 and
  ($t.records|group_by(.disposition)|map({key:.[0].disposition,value:length})|from_entries)==$t.stats and
  all($t.records[]; . as $r | ($r.disposition!="pending_ordinal_candidate" or ($r.pending_rules|length)>0) and all($r.pending_rules[]; . as $a |
    any((if $a.role=="primary" then $p[0].sources else $c[0].sources end)[]|select(.source==$t.source)|.rules[];
      .id==$a.id and .min==$r.block.ordinal and .max==$r.block.ordinal)))
' data/google/privacy-20261210-block-triage-v1.json >/dev/null
