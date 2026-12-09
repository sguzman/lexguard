# Project state — 2026-12-08

## Authorization
Google-only G01. Owner explicitly confirmed US generally, California specifically, and reusable Lean formalization of actual Google agreements. No other company until G01 complete and expansion authorized.

## Completed
- Bootstrap docs, evidence protocol and registry persisted at previous commit.
- Official US terms and privacy effective dates directly rechecked on 2026-12-08; archive/service index recorded previously.
- C01 partial implementation: dependency-free Rust source ID and SHA-256 inspection CLI, local acquisition wrapper, stable Nix 26.11 flake and lock copied from nix-pilot, Lean 4.35.0 standalone package with contract data types. Upstream head revisions recorded; data not imported.
- Formal corpus specification added, including coverage and distinction between contract interpretation and law.

- Added Nix-based CI workflow, capture integrity verifier and positive/tamper fixture. CI execution pending.
- Inspected first actual Google terms paragraph and recorded original paraphrases, scope and exception distinctions in docs/PILOT-G01.md. No byte-backed clause records yet.

## Pending
- Inspect CI run for this commit, address failures. Nix/Cargo/Lean absent in current container.
- Exercise capture, verify actual locale, document effective date, final URL, raw hash and extraction. Registry metadata is discovery only, not proof of captured version. Capture currently uses local ignored storage; publish provenance metadata after review, not raw corporate text.
- Implement deterministic extraction, clause IDs, Lexifina adapter and real clause formalizations. No actual Google clauses modeled in Lean yet. C02 narrow vertical slice next after minimum acquisition verification.

## Verification
Repository write must be verified by reading HEAD after commit. CI definition and fixture are committed but execution is unverified; no actual capture, compiler run, Lean theorem or legal finding verified in this iteration. No human action required while CI and development can proceed.

## Constraints
Stable Nix pin aligned with nix-pilot; Rust 1.99.1, Lean 4.35.0. Free public sources only. US federal + CA first, EU comparison later. No automatic declarations of illegality.
