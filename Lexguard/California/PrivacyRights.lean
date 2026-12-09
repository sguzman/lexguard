namespace Lexguard.California.PrivacyRights

-- Conditional comparison scaffold; legal scope must be established separately.
inductive Right where
  | know | delete | correct | optOutSaleSharing | limitSensitiveUse | nonDiscrimination
  deriving Repr, DecidableEq

inductive Scope where
  | applies | excluded | unknown
  deriving Repr, DecidableEq

inductive Response where
  | fulfilled | denied | unknown
  deriving Repr, DecidableEq

inductive Result where
  | possibleConflict | noConflictOnThisRule | outsideScope | unresolved
  deriving Repr, DecidableEq

def assess (scope : Scope) (validRequest : Option Bool) (exceptionApplies : Option Bool) (response : Response) : Result :=
  match scope, validRequest, exceptionApplies, response with
  | .excluded, _, _, _ => .outsideScope
  | .applies, some false, _, _ => .outsideScope
  | .applies, some true, some true, _ => .outsideScope
  | .applies, some true, some false, .fulfilled => .noConflictOnThisRule
  | .applies, some true, some false, .denied => .possibleConflict
  | _, _, _, _ => .unresolved

theorem unknownScope (v e : Option Bool) (r : Response) :
    assess .unknown v e r = .unresolved := by rfl

theorem denialWithoutException :
    assess .applies (some true) (some false) .denied = .possibleConflict := by rfl

theorem unknownException :
    assess .applies (some true) none .denied = .unresolved := by rfl

example : assess .applies (some true) (some true) .denied = .outsideScope := by decide
example : assess .applies (some true) (some false) .fulfilled = .noConflictOnThisRule := by decide

end Lexguard.California.PrivacyRights
