import Lexguard.Google.DeadlineAudit

namespace Lexguard.Google.DeadlineCaseEvidence
open Lexguard.California.CCPA2026 (Fact)

inductive Defense where
  | establishedOnModeledFacts | notEstablished | unresolved
  deriving Repr, DecidableEq

-- Not a judicial prediction. A proven historical agreement and applicable
-- clock are independent of whether mandatory protections override the bar.
def defense (versionApplies clockExpired noOverridingProtection : Fact) : Defense :=
  match versionApplies, clockExpired, noOverridingProtection with
  | .no, _, _ | _, .no, _ | _, _, .no => .notEstablished
  | .yes, .yes, .yes => .establishedOnModeledFacts
  | _, _, _ => .unresolved

theorem missingHistoricalVersion :
    defense .unknown .yes .yes = .unresolved := by rfl
theorem unknownAccrual :
    defense .yes .unknown .yes = .unresolved := by rfl
theorem mandatoryProtectionDefeatsBar :
    defense .yes .yes .no = .notEstablished := by rfl
theorem establishedHistoricalDefense :
    defense .yes .yes .yes = .establishedOnModeledFacts := by rfl

-- Regression witnesses for the narrow issues actually decided.
-- Schneider: subset of older copyright claims, not CLRA.
example : defense .yes .yes .yes = .establishedOnModeledFacts := by decide
-- Ray: cannot establish expired clock for all alleged violations.
example : defense .yes .unknown .unknown = .unresolved := by decide
-- Jehramyus: prior agreement not established in the record.
example : defense .unknown .yes .unknown = .unresolved := by decide

end Lexguard.Google.DeadlineCaseEvidence
