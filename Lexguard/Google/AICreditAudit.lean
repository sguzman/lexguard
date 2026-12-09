import Lexguard.Federal.ROSCA
import Lexguard.California.CCPA2026

namespace Lexguard.Google.AICreditAudit
open Lexguard.California.CCPA2026 (Fact)

inductive Result where
  | conditionalConflict | consistentOnModeledRule | outsideScope | unresolved
  deriving Repr, DecidableEq

-- §1749.5(a)(1),(e), operative April 1 2026. Scope must establish
-- the actual instrument qualifies; prepaid service units are not
-- presumed to be gift certificates.
def expiry (coveredCertificate soldWithExpiry exceptionApplies : Fact) : Result :=
  match coveredCertificate, soldWithExpiry, exceptionApplies with
  | .no, _, _ => .outsideScope
  | .yes, .no, _ | .yes, _, .yes => .consistentOnModeledRule
  | .yes, .yes, .no => .conditionalConflict
  | _, _, _ => .unresolved

-- §1749.5(b)(2),(c): cash redemption threshold in cents, not credit units.
def cashDuty (covered balanceKnownBelowThreshold exceptionApplies : Fact) : Fact :=
  match covered, balanceKnownBelowThreshold, exceptionApplies with
  | .no, _, _ | _, .no, _ | _, _, .yes => .no
  | .yes, .yes, .no => .yes
  | _, _, _ => .unknown

def belowThreshold (cents : Nat) : Fact :=
  if cents < 1500 then .yes else .no

def reloadLimit (reloads : Nat) : Result :=
  if reloads ≤ 5 then .consistentOnModeledRule else .conditionalConflict

theorem uncertainCreditClassification : expiry .unknown .yes .no = .unresolved := by rfl
theorem coveredExpiry : expiry .yes .yes .no = .conditionalConflict := by rfl
theorem qualifyingException : expiry .yes .yes .yes = .consistentOnModeledRule := by rfl
theorem strictCashThreshold : belowThreshold 1500 = .no := by decide
theorem belowCashThreshold : cashDuty .yes (belowThreshold 1499) .no = .yes := by decide
theorem sixthReload : reloadLimit 6 = .conditionalConflict := by decide
theorem fiveReloads : reloadLimit 5 = .consistentOnModeledRule := by decide
-- Whether a balance-triggered reload is a covered negative-option feature
-- is an external legal fact. No presumed actual consent.
theorem reloadScopeUnknown :
    Lexguard.Federal.ROSCA.assess .unknown ⟨.unknown,.unknown,.unknown⟩ = .unresolved := by decide

end Lexguard.Google.AICreditAudit
