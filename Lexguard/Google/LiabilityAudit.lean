import Lexguard.Google.Liability20260730
import Lexguard.California.WillfulInjury

namespace Lexguard.Google.LiabilityAudit
open Liability20260730 (Fact CapResult cap)
open Lexguard.California

inductive Outcome where
  | conditionalConflict
  | noConflictOnThisRule
  | unresolved
  deriving Repr, DecidableEq

-- Distinguish a qualified contractual claim from actual invocation.
-- A savings clause is relevant to facial reading but cannot prove practice.
def facialCLRA (scope : CLRA.Applicability) (specificOverride : Fact) : CLRA.Result :=
  match specificOverride with
  | .no => CLRA.assess scope .preservesRight
  | _ => CLRA.assess scope .ambiguous

def appliedCLRA (scope : CLRA.Applicability) (enforceableWaiverAsserted : Fact) : CLRA.Result :=
  match enforceableWaiverAsserted with
  | .yes => CLRA.assess scope .claimsEnforceable
  | .no => CLRA.assess scope .preservesRight
  | .unknown => CLRA.assess scope .ambiguous

-- Compare application of a nominal cap, not the mere presence of a cap.
-- Recoverable loss is an externally established amount before this limit.
def appliedWillfulInjury (caLaw : Option Bool) (claim : WillfulInjury.Claim)
    (fees recoverable : Nat) (capActuallyInvoked : Fact) : Outcome :=
  match caLaw, claim, capActuallyInvoked with
  | some true, .qualifyingWillfulInjury, .yes =>
      if recoverable > Liability20260730.nominalCap fees then .conditionalConflict
      else .noConflictOnThisRule
  | some true, .qualifyingWillfulInjury, .no => .noConflictOnThisRule
  | some true, .pureContractBreach, _ => .noConflictOnThisRule
  | _, _, _ => .unresolved

theorem savingsLanguagePreservesCLRA :
    facialCLRA .applies .no = .noConflictOnThisRule := by rfl
theorem savingsLanguageDoesNotDetermineApplication :
    appliedCLRA .applies .unknown = .unresolved := by rfl
theorem contradictoryWaiverAssertion :
    appliedCLRA .applies .yes = .modeledConflict := by rfl
theorem actualCapMayConflict :
    appliedWillfulInjury (some true) .qualifyingWillfulInjury 0 100000 .yes =
      .conditionalConflict := by decide
theorem unappliedCapNoConflict :
    appliedWillfulInjury (some true) .qualifyingWillfulInjury 0 100000 .no =
      .noConflictOnThisRule := by rfl
theorem unknownApplicationUnresolved :
    appliedWillfulInjury (some true) .qualifyingWillfulInjury 0 100000 .unknown =
      .unresolved := by rfl

example : appliedWillfulInjury (some true) .qualifyingWillfulInjury 0 10000 .yes =
  .noConflictOnThisRule := by decide
example : cap 0 .no .yes .yes = .exception := by rfl
example : appliedWillfulInjury (some true) .pureContractBreach 0 100000 .yes =
  .noConflictOnThisRule := by rfl

end Lexguard.Google.LiabilityAudit
