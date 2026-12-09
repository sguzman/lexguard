import Lexguard.Google.Content20260730
import Lexguard.Google.Enforcement20260730
import Lexguard.California.CCPA2026

namespace Lexguard.Google.ContentEnforcementAudit
open Lexguard.California.CCPA2026 (Fact)

inductive Outcome where
  | conditionalConflict | noConflictOnThisRule | unresolved
  deriving Repr, DecidableEq

-- 17 USC 101: nonexclusive license itself is excluded from copyright
-- ownership transfer. Other conveyances are outside this narrow test.
def ownershipTransferByLicense (nonexclusive : Fact) : Fact :=
  match nonexclusive with
  | .yes => .no
  | _ => .unknown

theorem nonexclusiveNotOwnershipTransfer :
    ownershipTransferByLicense .yes = .no := by rfl

-- CA Civil Code 1798.125(a)(1)(A): narrow denial-of-service branch.
-- Causation and applicability (including any relevant lawful qualification)
-- are external facts. Mere temporal sequence is not causation.
def retaliation (covered protectedExercise denial becauseOfExercise
    lawfulQualification : Fact) : Outcome :=
  match covered, protectedExercise, denial, becauseOfExercise, lawfulQualification with
  | .no, _, _, _, _ | _, .no, _, _, _ | _, _, .no, _, _ |
    _, _, _, .no, _ => .noConflictOnThisRule
  | .yes, .yes, .yes, .yes, .no => .conditionalConflict
  | .yes, .yes, .yes, .yes, .yes => .noConflictOnThisRule
  | _, _, _, _, _ => .unresolved

theorem retaliatoryDenial :
    retaliation .yes .yes .yes .yes .no = .conditionalConflict := by rfl
theorem timingAloneInsufficient :
    retaliation .yes .yes .yes .unknown .no = .unresolved := by rfl
theorem independentReason :
    retaliation .yes .yes .yes .no .no = .noConflictOnThisRule := by rfl

-- Procedural promises, distinct from statutory retaliation. Advance notice
-- has an extra reasonable-possibility qualifier; other procedural steps
-- retain the common exceptions.
structure ProcedureDuties where
  notice : Bool
  reasons : Bool
  opportunity : Bool
  deriving Repr, DecidableEq

def procedureDuties (coveredAction noticeReasonablyPossible commonException : Bool) :
    ProcedureDuties :=
  let base := coveredAction && !commonException
  ⟨base && noticeReasonablyPossible, base, base⟩

theorem noticeImpossibilityNotGlobalException :
    procedureDuties true false false = ⟨false, true, true⟩ := by rfl
theorem commonException :
    procedureDuties true true true = ⟨false, false, false⟩ := by rfl

-- Contractual grounds do not resolve the independent statutory causation test.
example : Enforcement20260730.listedGround ⟨true, false, false⟩ = true ∧
    retaliation .yes .yes .yes .unknown .no = .unresolved := by decide

end Lexguard.Google.ContentEnforcementAudit
