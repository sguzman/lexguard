import Lexguard.Contract

namespace Lexguard.Google.VirtualItemsObserved20261211

-- Observed undated incorporated policy. Source date is a retrieval label, not effectiveness.
def entry (id locator : String) (kind : NormKind) (actor action : String) (conditions exceptions : List String) : ClauseEntry :=
  let ref : ClauseRef := { documentId := "youtube-virtual-items-viewers", versionId := "observed-2026-12-11-en", clauseId := id, sourceUrl := "https://support.google.com/youtube/answer/15333704", locator := locator }
  { source := ref, status := .unresolved, norms := [{ source := ref, kind := kind, actor := actor, action := action, conditions := conditions, exceptions := exceptions }] }

def corpus : List ClauseEntry :=
  [ entry "vi-jewels" "What are Jewels?" .definition "Jewels" "Purchased virtual items redeemable for gifts or hype" [] []
  , entry "vi-age-location" "Buy Jewels" .duty "Viewer" "Meet age and territorial purchase requirements" ["Age at least 18", "Eligible location"] []
  , entry "vi-account-loss" "Purchase & amount limits" .effect "Viewer" "Lose remaining items upon account deletion or termination; no migration" ["Account deleted or terminated"] []
  , entry "vi-combined-cap" "Purchase & amount limits" .effect "Viewer" "Combined purchase ceilings: USD 2000 daily and USD 8000 weekly or local equivalent" [] []
  , entry "vi-balance-cap" "Purchase & amount limits" .effect "Viewer" "Maximum available balance of 120000 Jewels" [] []
  , entry "vi-change" "Purchase & amount limits" .power "Google" "Alter program parameters including pricing and redemption requirements" [] []
  , entry "vi-bonus-expiry" "Jewels with expiration dates" .effect "Viewer" "Promotional units can expire" ["Bonus Jewels"] []
  , entry "vi-redemption-order" "Jewels with expiration dates" .representation "Google" "Redeem earliest expiring units first, then oldest undated units" [] []
  , entry "vi-history" "Jewels with expiration dates" .representation "Google" "Provide access to transaction history and remaining balance" [] []
  , entry "vi-refund" "Refunds for Jewels" .effect "Viewer" "Generally final purchases; read with parent terms and linked refund rules" [] ["Applicable law or refund policy under parent terms"]
  , entry "vi-discontinuation-support" "Refunds for Jewels" .procedure "Viewer" "Contact support following program changes materially impairing remaining units" [] []
  , entry "vi-refund-route" "Refunds for Jewels" .procedure "Viewer" "Seek assistance from YouTube for web/Android purchases, Apple for Apple signup" [] []
  , entry "vi-law" "Jewels program requirements" .duty "Viewer" "Comply with applicable purchasing laws" [] []
  , entry "vi-account" "Jewels program requirements" .duty "Viewer" "Maintain active Google account to acquire or use Jewels" [] []
  , entry "vi-creator-payment" "Jewels program requirements" .prohibition "Viewer" "Do not use program to transfer money or monetary value to creators" [] []
  , entry "vi-termination" "Jewels program requirements" .power "Google" "May end program access immediately on determination of prohibited creator payment attempt" [] []
  , entry "vi-revenue-share" "Jewels program requirements" .representation "Google" "May compensate eligible creators under separate bilateral arrangements" [] []
  , entry "vi-promotion-terms" "Promotional Jewels and usage" .effect "Viewer" "Bonus units subject to parent and promotion-specific terms" [] []
  , entry "vi-expiry-notice" "Promotional Jewels and usage" .representation "Google" "Advance notice of bonus expiration" ["Bonus units expire"] []
  , entry "vi-gift-identity" "Gifts powered by Jewels" .representation "Google" "Gifting may display viewer identity publicly" ["Gift sent"] []
  , entry "vi-default-bundle" "Using Jewels to send Gifts" .representation "Google" "Default top-up bundle is the lowest-priced sufficient option" ["Insufficient units for selected gift"] []
  , entry "vi-gift-eligibility" "Eligible live streams" .effect "Viewer" "Gift-enabled streams require eligible creators and activation" [] []
  , entry "vi-hype-paid" "Hype powered by Jewels" .effect "Viewer" "Jewels allow additional Hype beyond the weekly free allowance" [] []
  , entry "vi-hype-recognition" "Hype powered by Jewels" .representation "Google" "Add the viewer handle to video-description recognition for qualifying paid Hype" ["Within first seven days"] []
  , entry "vi-hype-eligibility" "Hype with Jewels eligibility" .effect "Viewer" "Paid Hype requires recent upload, creator below 500000 subscribers and creator opt-in" [] []
  , entry "vi-hype-us" "Hype with Jewels availability" .representation "Google" "US is included among paid Hype territories" [] []
  , entry "vi-hype-topup" "How to Hype with Jewels" .procedure "Viewer" "Offer Jewels purchase when balance cannot cover chosen Hype" ["Insufficient balance"] [] ]

example : corpus.length = 27 := by decide

-- Policy-only USD ceilings; inputs are post-transaction totals across covered categories.
-- A true result does not establish eligibility or legal permission.
def withinCombinedCeilings (dailyCents weeklyCents balance : Nat) : Bool :=
  decide (dailyCents ≤ 200000 ∧ weeklyCents ≤ 800000 ∧ balance ≤ 120000)

theorem inclusiveCeilings : withinCombinedCeilings 200000 800000 120000 = true := by decide
theorem dailyExcessRejected : withinCombinedCeilings 200001 200001 1 = false := by decide
theorem weeklyExcessRejected : withinCombinedCeilings 1 800001 1 = false := by decide
theorem balanceExcessRejected : withinCombinedCeilings 1 1 120001 = false := by decide

end Lexguard.Google.VirtualItemsObserved20261211
