import Lexguard.California.CCPA2026

namespace Lexguard.California.AutomaticRenewal
open CCPA2026 (Fact)

inductive Assessment where
  | conditionalConflict | satisfiesModeledRule | outsideScope | unresolved
  deriving Repr, DecidableEq

-- Scope includes California consumer, covered business/offer and operative
-- contract version, including the July 2025 transition and exemptions.
def assess (scope satisfied : Fact) : Assessment :=
  match scope, satisfied with
  | .no, _ => .outsideScope
  | .yes, .yes => .satisfiesModeledRule
  | .yes, .no => .conditionalConflict
  | _, _ => .unresolved

def allFacts (fs : List Fact) : Fact :=
  if fs.contains .no then .no
  else if fs.all (· == .yes) then .yes
  else .unknown

def window (days : Option Nat) (lo hi : Nat) : Fact :=
  match days with
  | none => .unknown
  | some n => if lo ≤ n ∧ n ≤ hi then .yes else .no

-- §17602(g)(2): days before the fee change takes effect, not necessarily
-- the day a payment instrument is charged or authorized.
def feeNotice (days : Option Nat) (clearNotice retainableCancellationInfo : Fact) : Fact :=
  allFacts [window days 7 30, clearNotice, retainableCancellationInfo]

-- §17602(b): annual initial term takes precedence over a long trial.
-- External facts account for the specified trial exception.
def renewalReminder (annualInitialTerm longTrialNoticeApplies : Fact)
    (daysBeforeRenewal daysBeforeTrialExpiry : Option Nat) (contentSatisfied : Fact) : Fact :=
  match annualInitialTerm, longTrialNoticeApplies with
  | .yes, _ => allFacts [window daysBeforeRenewal 15 45, contentSatisfied]
  | .no, .yes => allFacts [window daysBeforeTrialExpiry 3 21, contentSatisfied]
  | .no, .no => .yes
  | _, _ => .unknown

-- §17602(a)(4),(6) separate consent evidence and preservation.
-- Dates are modeled as elapsed whole months, not calendar computation.
def retentionMonths (terminationMonth : Nat) : Nat := max 36 (terminationMonth + 12)

def onlineCancellation (onlineEnrollment onlineAtWill unobstructed accessibleMethod : Fact) : Fact :=
  match onlineEnrollment with
  | .no => .yes
  | .yes => allFacts [onlineAtWill, unobstructed, accessibleMethod]
  | .unknown => .unknown

theorem feeThirtyDays : feeNotice (some 30) .yes .yes = .yes := by decide
theorem feeTooEarly : feeNotice (some 31) .yes .yes = .no := by decide
theorem feeTooLate : feeNotice (some 6) .yes .yes = .no := by decide
theorem missingCancellationInfo : feeNotice (some 30) .yes .no = .no := by decide
theorem unknownEffectiveDate : feeNotice none .yes .yes = .unknown := by decide
theorem annualSupersedesTrial : renewalReminder .yes .yes (some 20) (some 2) .yes = .yes := by decide
theorem trialWindow : renewalReminder .no .yes none (some 10) .yes = .yes := by decide
theorem obstructionConflict :
    assess .yes (onlineCancellation .yes .yes .no .yes) = .conditionalConflict := by decide
theorem longContractRetention : retentionMonths 60 = 72 := by decide
theorem shortContractRetention : retentionMonths 6 = 36 := by decide

end Lexguard.California.AutomaticRenewal
