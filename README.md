# Lexguard

Applied legal reasoning: audit corporate agreements against versioned legal authorities using Lexifina.

**Active campaign: G01 — Google only.** No other company may enter the corpus until the Google campaign is complete and the owner authorizes expansion.

Lexguard is an independent research project, not affiliated with Google or Lexifina. It identifies evidence-backed candidate conflicts, not automatic declarations of illegality.

- [Campaign plan](docs/CAMPAIGN-G01.md)
- [Research protocol](docs/PROTOCOL.md)
- [Source registry](data/google/sources.json)
- [Project state and handoff](STATE.md)

Upstream: [Lexifina Global Law](https://github.com/lexifina/global-law) and [Lean US Law](https://github.com/lexifina/lean-us-law). Planned stack: Rust, Lean 4, SQLite and pinned stable Nix; no paid datasets or services required. Verify upstream corpus coverage and licenses before ingestion.

The Google agreements will also be published as a reusable, independently buildable Lean corpus with source references, typed norms, and explicit unresolved interpretations. See [formal corpus design](docs/FORMAL-CORPUS.md).

Status: baseline infrastructure CI passed; first provisional Google clause formalizations added, new Lean checks pending. No legal conflict findings yet.

Local development: `nix develop -c bash scripts/check.sh`. Source capture: `nix develop -c bash scripts/capture.sh google-us-tos` (writes ignored local data).


Source review qualification: see [source provenance correction](docs/SOURCE-PROVENANCE-CORRECTION-20261211.md). Historical rendered review claims without substantiated retrieval are provisional; alignment and compilation do not prove legal semantics.
