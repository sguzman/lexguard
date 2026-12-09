# Project state — 2026-12-08

## Authorization
Owner approved Lexguard and Google-only first campaign. See docs/CAMPAIGN-G01.md. No company expansion without approval.

## Completed
- Repository bootstrap documentation, research protocol and initial source registry.
- Official Google US terms (effective 2026-07-30), privacy policy (effective 2026-11-30), archive and service index discovered by direct page inspection; not downloaded or hashed.
- Lexifina documentation reviewed in initial planning; integration not implemented.

## Pending
- C01: inspect stable Nix pin conventions (nix-pilot); implement minimal Rust source registry/provenance pipeline, deterministic snapshots and tests. Pin and verify relevant Lexifina upstream data and licenses.
- C02 onward: see campaign plan.

## Verification
No code, CI, contract snapshots, legal findings, or Lean proofs exist yet. Do not claim otherwise. Bootstrap files are the only new deliverables. Next turn should confirm repository head and read this file, then implement C01; do not re-bootstrap or re-plan.

## Decisions and constraints
US federal + California consumer pilot first, EU comparison later; selected as initial bounded jurisdictions, not exhaustive legal coverage. Rust/Lean/SQLite/stable Nix planned. Public/free sources only. Use minimal quotations for public reports. No human action required at bootstrap.
