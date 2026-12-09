namespace Lexguard.California.WillfulInjury

-- Narrow holding: damages limits for qualifying willful injury are invalid.
-- Pure contractual breach without qualifying independent duty is distinct.
inductive Claim where
  | qualifyingWillfulInjury | pureContractBreach | unknown
  deriving DecidableEq, Repr

inductive Assessment where
  | prohibitedLimit | notProhibitedByThisHolding | unresolved
  deriving DecidableEq, Repr

def assess (caLawApplies : Option Bool) (claim : Claim) (limitsOtherwiseRecoverableDamages : Bool) : Assessment :=
  match caLawApplies, claim, limitsOtherwiseRecoverableDamages with
  | some true, .qualifyingWillfulInjury, true => .prohibitedLimit
  | some true, .pureContractBreach, _ => .notProhibitedByThisHolding
  | _, _, _ => .unresolved

theorem qualifyingLimitInvalid :
    assess (some true) .qualifyingWillfulInjury true = .prohibitedLimit := by rfl

theorem unknownJurisdictionUnresolved (c : Claim) (b : Bool) :
    assess none c b = .unresolved := by cases c <;> cases b <;> rfl

example : assess (some true) .pureContractBreach true = .notProhibitedByThisHolding := by rfl

end Lexguard.California.WillfulInjury
