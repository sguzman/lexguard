#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
jq -en --slurpfile links data/law/audit-authority-links.json \
  --slurpfile ca data/law/lexifina-california-sections.json \
  --slurpfile fed data/law/lexifina-federal-subdivisions.json \
  --slurpfile cc data/law/lexifina-california-coverage.json \
  --slurpfile fc data/law/lexifina-federal-coverage.json '
  $links[0] as $l |
  ($l.links | length > 0) and
  ([$ca[0],$fed[0],$cc[0],$fc[0]] | all(.revision == $l.revision)) and
  all($l.links[]; . as $a |
    ($a.jurisdiction == "ca" or $a.jurisdiction == "federal") and
    (if $a.jurisdiction == "ca" then $ca[0] else $fed[0] end |
     any(.sections[]; .section == $a.section and .locator == $a.locator and
       ($a.subdivision == "" or (.subdivisions | index($a.subdivision) != null)))) and
    (if $a.jurisdiction == "ca" then $cc[0] else $fc[0] end |
     any(.sections[]; .section == $a.section and .symbol == $a.coverage_symbol)))
'
