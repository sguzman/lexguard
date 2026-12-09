namespace Lexguard.California.CLRA

/-- Conditional interpretation of Civil Code §1751, pending primary-source
and applicability review. Unknown applicability is not false. -/
inductive Applicability where
  | applies | excluded | unknown
  deriving DecidableEq, Repr

inductive WaiverClaim where
  | claimsEnforceable | preservesRight | ambiguous
  deriving DecidableEq, Repr

inductive Result where
  | modeledConflict | noConflictOnThisRule | unresolved | outsideScope
  deriving DecidableEq, Repr

def assess (scope : Applicability) (claim : WaiverClaim) : Result :=
  match scope, claim with
  | .excluded, _ => .outsideScope
  | .unknown, _ => .unresolved
  | .applies, .claimsEnforceable => .modeledConflict
  | .applies, .preservesRight => .noConflictOnThisRule
  | .applies, .ambiguous => .unresolved

theorem unknownScopeNeverConcludes (claim : WaiverClaim) :
    assess .unknown claim = .unresolved := by rfl

theorem applicableEnforceableWaiverConflicts :
    assess .applies .claimsEnforceable = .modeledConflict := by rfl

theorem preservationIsNotConflict :
    assess .applies .preservesRight = .noConflictOnThisRule := by rfl

example : assess .excluded .claimsEnforceable = .outsideScope := by decide
example : assess .applies .ambiguous = .unresolved := by decide

end Lexguard.California.CLRA
