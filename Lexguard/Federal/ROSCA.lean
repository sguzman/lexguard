import Lexguard.California.CCPA2026

namespace Lexguard.Federal.ROSCA
open Lexguard.California.CCPA2026 (Fact)

inductive Result where
  | conditionalConflict | satisfiesModeledRule | outsideScope | unresolved
  deriving Repr, DecidableEq

-- 15 USC 8403. Timing is part of the disclosure/consent predicate.
-- Scope includes a covered internet negative-option sale and a charge or attempt.
structure Requirements where
  materialTermsBeforeBilling : Fact
  expressInformedConsentBeforeCharge : Fact
  simpleStopRecurringCharges : Fact
  deriving Repr, DecidableEq

def assess (scope : Fact) (f : Requirements) : Result :=
  let facts := [f.materialTermsBeforeBilling, f.expressInformedConsentBeforeCharge,
    f.simpleStopRecurringCharges]
  match scope with
  | .no => .outsideScope
  | .unknown => .unresolved
  | .yes =>
      if facts.contains .no then .conditionalConflict
      else if facts.all (· == .yes) then .satisfiesModeledRule
      else .unresolved

theorem absentConsent : assess .yes ⟨.yes,.no,.yes⟩ = .conditionalConflict := by decide
theorem obstructedCancellation : assess .yes ⟨.yes,.yes,.no⟩ = .conditionalConflict := by decide
theorem lateDisclosure : assess .yes ⟨.no,.yes,.yes⟩ = .conditionalConflict := by decide
theorem allRequirements : assess .yes ⟨.yes,.yes,.yes⟩ = .satisfiesModeledRule := by decide
theorem missingEvidence : assess .yes ⟨.yes,.unknown,.yes⟩ = .unresolved := by decide
theorem notCovered : assess .no ⟨.no,.no,.no⟩ = .outsideScope := by decide

end Lexguard.Federal.ROSCA
