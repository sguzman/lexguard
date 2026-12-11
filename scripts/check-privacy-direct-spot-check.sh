#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
jq -e --slurpfile e data/google/general-expansion-alignment-evidence-v6.json '
  . as $r | ($r.records|length)==11 and ($r.records|map(.id)|unique|length)==11 and
  all($r.records[]; . as $x |
    .validation_status=="direct_rendered_spot_check_not_independent_or_byte_equated" and
    .rendered_locator.observed_effective_date=="2026-12-10" and
    (.rendered_locator.line_range|length)==2 and
    .rendered_locator.line_range[0]<=.rendered_locator.line_range[1] and
    any($e[0].records[]; .provisional_id==$x.id and .text_sha256==$x.text_sha256 and .candidates==[$x.primary_candidate] and .status=="anchor_matched_unreviewed"))
' data/google/privacy-20261210-direct-spot-check-v1.json >/dev/null
