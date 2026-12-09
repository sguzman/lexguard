import Lexguard.Federal.ROSCA
import Lexguard.California.AutomaticRenewal

namespace Lexguard.Google.SubscriptionEvidence
open Lexguard.California.CCPA2026 (Fact)

-- Published support documentation is evidence of a stated mechanism,
-- not evidence that a user can actually complete cancellation.
def publishedFlow : Lexguard.Federal.ROSCA.Requirements :=
  ⟨.unknown,.unknown,.unknown⟩

inductive Plan where
  | renewal | committedInstallments | prepaid
  deriving Repr, DecidableEq

-- This identifies which kind of future charge is at issue; an installment
-- label is not itself a statutory exemption.
def renewalCharge (plan : Plan) : Fact :=
  match plan with
  | .renewal => .yes
  | .committedInstallments => .unknown
  | .prepaid => .no

theorem helpPageNotRuntimeProof :
    Lexguard.Federal.ROSCA.assess .yes publishedFlow = .unresolved := by decide
theorem prepaidNotRenewalCharge : renewalCharge .prepaid = .no := by rfl
theorem installmentClassificationUnresolved :
    renewalCharge .committedInstallments = .unknown := by rfl

-- §17602(e)(2) narrow online retention-offer branch.
def retentionOffer (shown directCancelVisible promptlyProcessed unobstructed : Fact) : Fact :=
  match shown with
  | .no => .yes
  | .unknown => .unknown
  | .yes => Lexguard.California.AutomaticRenewal.allFacts
      [directCancelVisible,promptlyProcessed,unobstructed]

theorem hiddenCancelDuringOffer :
    retentionOffer .yes .no .yes .yes = .no := by decide
theorem compliantOfferPossible :
    retentionOffer .yes .yes .yes .yes = .yes := by decide

end Lexguard.Google.SubscriptionEvidence
