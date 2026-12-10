#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
registry=${1:-data/google/paid-general-evidence-graph-v2.json}
evidence=data/google/paid-general-alignment-evidence-v3.json
jq -e --slurpfile evidence "$evidence" --slurpfile review data/google/paid-general-semantic-review-v2.json '
  . as $g | $evidence[0] as $e | $review[0] as $v |
  ($g.records|length)==82 and ($g.blocks|length)==84 and
  ($g.records|map(.id)|sort)==($e.records|map(.provisional_id)|sort) and
  ($g.records|map(.id)|sort)==($v.records|map(.id)|sort) and
  ($g.blocks|map(.block)|sort_by(.ordinal))==($e.blocks|map(.block)|sort_by(.ordinal)) and
  all($e.records[]; .text_sha256==$g.text_sha256 and .status=="anchor_matched_unreviewed") and
  all($g.records[]; . as $r |
    any($e.records[]; .provisional_id==$r.id and .candidates==[$r.primary]) and
    any($v.records[]; .id==$r.id and .section==$r.section) and
    all($r.additional[]; . as $a | any($g.blocks[]; .block==$a.block) and ($a.role|length)>0) and
    ($r.additional|map(.block.id)|unique|length)==($r.additional|length) and
    all($r.additional[]; .block.id!=$r.primary.id)) and
  all($g.blocks[]; . as $b |
    ($b.primary_ids|sort)==([$g.records[]|select(.primary.id==$b.block.id)|.id]|sort) and
    ($b.additional_refs|sort_by(.id,.role))==([$g.records[] as $r|$r.additional[]|select(.block.id==$b.block.id)|{id:$r.id,role}]|sort_by(.id,.role)) and
    ($b.role|length)>0) and
  all($g.records[]|select(.section=="6"); any(.additional[]; .role=="shared_scope" and .block.ordinal==56)) and
  ([$g.records[]|select(.section=="6")]|length)==6 and
  ($g.open_coverage_gaps|length)==0 and ($g.resolved_prior_gaps|length)==6 and all($g.resolved_prior_gaps[]; . as $gap | ($gap.resolution_ids|length)>0 and all($gap.resolution_ids[]; . as $id | any($g.records[]; .id==$id and .primary.ordinal==$gap.block)))
' "$registry" >/dev/null
echo "General paid evidence graph: 82 groups, 84 blocks; bidirectional candidate links verified."
