import Lexguard.California.AutomaticRenewal
import Lexguard.Google.Play20261117

namespace Lexguard.Google.PlayRenewalAudit
open Lexguard.California.CCPA2026 (Fact)
open Lexguard.California.AutomaticRenewal

-- Two clocks. No inference of actual timing from a general terms promise.
def playNotice (daysBeforeCharge : Option Nat) : Fact :=
  match daysBeforeCharge with
  | none => .unknown
  | some n => if 30 ≤ n then .yes else .no

def jointNotice (daysBeforeCharge daysBeforeEffective : Option Nat)
    (clearNotice cancellationInfo : Fact) : Fact :=
  allFacts [playNotice daysBeforeCharge, feeNotice daysBeforeEffective clearNotice cancellationInfo]

theorem simultaneousThirty : jointNotice (some 30) (some 30) .yes .yes = .yes := by decide
theorem simultaneousThirtyOne : jointNotice (some 31) (some 31) .yes .yes = .no := by decide
theorem earlyChargeDifferentClocks : jointNotice (some 30) (some 32) .yes .yes = .no := by decide
theorem policyAloneInsufficient : jointNotice none none .unknown .unknown = .unknown := by decide
theorem shorterNoticeFailsContract : playNotice (some 29) = .no := by decide

end Lexguard.Google.PlayRenewalAudit
