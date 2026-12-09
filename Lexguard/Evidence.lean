namespace Lexguard.Evidence

inductive Status where
  | allegation | settlement | adjudicated | independentlyObserved
  deriving Repr, DecidableEq

inductive TemporalMatch where
  | samePeriod | historicalOnly | unknown
  deriving Repr, DecidableEq

inductive Assessment where
  | eligibleForPredicateReview | insufficient
  deriving Repr, DecidableEq

-- A settlement alone is not an adjudicated finding or a current observation.
-- Eligibility does not imply that any substantive statutory predicate holds.
def eligible (status : Status) (period : TemporalMatch) (sameEntityAndPractice : Bool) : Assessment :=
  match status, period, sameEntityAndPractice with
  | .adjudicated, .samePeriod, true => .eligibleForPredicateReview
  | .independentlyObserved, .samePeriod, true => .eligibleForPredicateReview
  | _, _, _ => .insufficient

theorem historicalInsufficient (s : Status) (b : Bool) :
    eligible s .historicalOnly b = .insufficient := by cases s <;> cases b <;> rfl

theorem settlementAloneInsufficient (p : TemporalMatch) (b : Bool) :
    eligible .settlement p b = .insufficient := by cases p <;> cases b <;> rfl

example : eligible .independentlyObserved .samePeriod true = .eligibleForPredicateReview := by rfl

end Lexguard.Evidence
