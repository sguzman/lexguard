# Project state — 2026-12-08

## Authorization
G01 Google only; US federal and California specifically, reusable Lean formalization. No other company until G01 completion and owner authorization.

## Completed
- Bootstrap docs and source registry; Rust acquisition utility, pinned stable Nix 26.11 (nix-pilot), Lean 4.35, pinned Lexifina upstream revisions.
- Baseline CI run 48200255246 on 9db67263904889486f9669e4fcf747b032d9a438 succeeded: cargo tests, Clippy, capture integrity fixture, initial Lean build.
- Official US terms re-read, effective 2026-07-30, including service change notice, term amendments, California governing law and reserved nonwaivable rights.
- First provisional Lean corpus: four source-located entries, six norms, two typed notice models, three general theorems and scenario checks. All entries unresolved until alignment and interpretation review; new compilation pending.
- Google capture probe 48201181749 succeeded for both US terms and privacy. Sanitized metadata persisted in data/google/capture-evidence-20261209.json; raw bytes ephemeral. CI 48201181785 failed only at final Lean provenance example (maximum recursion depth); Rust tests passed. Scoped maxRecDepth attempt failed in CI 48208208461 because a declaration doc comment preceded set_option. Changed it to ordinary comment; new CI pending. Capture rerun 48208208638 succeeded. Added pinned libxml2 main-region extraction, source-hash metadata, positive/missing/duplicate fixtures and live probe integration; no actual extraction verified yet.

## Next
1. Check CI on new HEAD; if recursion still fails, replace whole-corpus decide with structural per-entry proofs. Inspect extraction probe and fixtures; if Google lacks a unique main element, verify actual HTML structure before selecting alternate container. Capture metadata already persisted; document content alignment remains pending.
2. Implement reproducible extraction, locale/effective date check, text offsets and stable clause identifiers; align provisional models. Establish durable local raw capture strategy without public redistribution.
3. Compare notice clauses with a narrow, verified federal/CA authority and explicit applicability, then expand Google general corpus. Lexifina adapter still pending.

## Verification
Prior baseline CI passed; live capture probe passed, new model CI failed at final provenance check. Second scoped fix pending CI; new extraction pipeline unverified. Actual byte alignment not verified. No legal conflicts or statutory comparisons established. No human action required while development/CI can proceed.
