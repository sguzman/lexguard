# Reusable Google agreement corpus

Approved deliverable: formalize Google's actual US agreements in Lean 4, with California applicability explicit. This is a research artifact in its own right, independent of the audit conclusions.

## Layers

1. Source/version registry: source URL, effective date as reported, retrieval metadata, byte hash, locale, party, user class, product and source offsets in a versioned extracted text.
2. Clause coverage: each segment classified as operative, non-normative, unresolved or not yet reviewed. Never treat absence of an encoded norm as absence of a contractual condition.
3. Norm layer: distinguish duties, prohibitions, permissions, powers, rights, exemptions, definitions, effects and other claims. Represent actor, action, conditions, exceptions, temporal and jurisdictional scope. The upstream UsLaw.Kernel.Norm vocabulary has text fields and legal locations; contract source IDs are a different namespace. An adapter will map the shared vocabulary without pretending a contract clause is a statutory location.
4. Semantic layer: typed predicates only where the interpretation is justified; keep uncertainty and alternative readings. Link each predicate to the source and review record. Separate contractual assertions from legal validity.
5. Audit layer: applicable legal authority and counterexamples/witnesses, explicitly parameterized over interpretation and applicability assumptions. Proofs are conditional on their premises.

## Deliverables

- Standalone Lean package with corpus modules organized by agreement and version; no dependence on a full upstream Lean build for basic use.
- Machine-readable provenance and coverage manifests, reproducible generators, fixtures and checks.
- Minimal source quotations where needed; do not redistribute entire corporate texts without a suitable basis. Publish references and original formal representations.
- Tests for source/coverage consistency, negative controls, exceptions and proof assumptions. No sorry or project-specific axioms in accepted proofs.

## Current state

The base Lean types passed CI at 9db6726. Lexguard/Google/Terms20260730.lean contains four provisional source-located clause entries, six norms and two conditional notice models. Raw hash and offsets are absent; every entry remains unresolved pending capture alignment and review. Compilation of this new module is pending. Upstream revisions are recorded in data/google/sources.json.

CI run 48201181785 reached the final provenance consistency check, which exceeded Lean's default recursion depth. A scoped recursion limit increase is proposed; verification pending. Capture probe 48201181749 succeeded for both documents; durable metadata is in data/google/capture-evidence-20261209.json. Raw CI bytes were not retained, so these hashes must not be attached to provisional clause entries without matching byte-level alignment.

CI 48208592485 successfully built the Google Lean module, including the provenance consistency example. Live probe 48208592670 acquired both documents but extraction failed because the original //main selector did not yield exactly one node. The new selector accepts a unique HTML or ARIA main landmark, with aggregate diagnostics on failure. Live verification remains pending; no clause offsets or source alignment yet.
