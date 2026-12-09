import Lexguard.Google.YouTube20231215
import Lexguard.California.CCPA2026

namespace Lexguard.Google.DeadlineAudit
open Lexguard.California.CCPA2026 (Fact)

-- Each clock is evaluated independently, including applicable tolling.
-- Statutory timeliness is a supplied legal fact, not inferred from accrual.
inductive Assessment where
  | conditionalConflict | noLostWindow | outsideScope | unresolved
  deriving Repr, DecidableEq

def assess (clraApplies coveredClaim statutoryTimely contractBars
    mandatoryProtectionOperative : Fact) : Assessment :=
  match clraApplies, coveredClaim, statutoryTimely, contractBars, mandatoryProtectionOperative with
  | .no, _, _, _, _ | _, .no, _, _, _ => .outsideScope
  | _, _, .no, _, _ | _, _, _, .no, _ => .noLostWindow
  | .yes, .yes, .yes, .yes, .yes => .conditionalConflict
  | _, _, _, _, _ => .unresolved

-- Nominal illustrative months only: common starting date, no tolling,
-- no special computation rules. Not a legal calendar calculator.
def nominalLostWindow (months : Nat) : Bool :=
  decide (12 < months ∧ months ≤ 36)

theorem nominalWitness : nominalLostWindow 24 = true := by decide
theorem beforeContractDeadline : nominalLostWindow 10 = false := by decide
theorem afterStatutoryDeadline : nominalLostWindow 37 = false := by decide
theorem protectedWindow : assess .yes .yes .yes .yes .yes = .conditionalConflict := by rfl
theorem unknownPreemptionOrProtection :
    assess .yes .yes .yes .yes .unknown = .unresolved := by rfl
theorem unknownAccrualOrTolling :
    assess .yes .yes .unknown .yes .yes = .unresolved := by rfl
theorem nonConsumerOutside :
    assess .no .yes .yes .yes .yes = .outsideScope := by rfl

-- The cited Gostev reasoning identifies shortening as a factor rather than
-- an automatic judgment. Both procedural and substantive predicates matter.
def unconscionability (procedural substantive : Fact) : Fact :=
  match procedural, substantive with
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

theorem substantiveAloneInsufficient :
    unconscionability .unknown .yes = .unknown := by rfl

end Lexguard.Google.DeadlineAudit
