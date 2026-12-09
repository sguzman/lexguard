import Lexguard.Contract

namespace Lexguard.Google.One20261001

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"one-terms", "2026-10-01-en", id, "https://one.google.com/terms-of-service", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected paraphrases; not full semantic alignment.
def corpus : List ClauseEntry :=
  [ entry "one-scope" "1" .effect "User"
      "Shared storage, benefits and designated AI access"
  , entry "one-seller" "1,2" .effect "User"
      "Separate seller contract; US Play seller Google LLC"
  , entry "one-credit-price" "1 / AI Credits" .power "Google"
      "Change feature credit cost"
  , entry "one-credit-expiry" "1 / AI Credits" .effect "User"
      "Acquisition-specific expiration"
  , entry "one-credit-transfer" "1 / AI Credits" .prohibition "User"
      "Resale or transfer"
  , entry "one-credit-value" "1 / AI Credits" .effect "User"
      "Prepaid feature access, not cash-redeemable"
  , entry "one-credit-forfeit" "1 / AI Credits" .effect "User"
      "Unused credits may be forfeited on cancellation subject to refund policies"
  , entry "one-renewal" "2" .effect "User"
      "Indefinite subscription with recurring charges"
  , entry "one-payment-agent" "2" .effect "Third-party seller"
      "Handle billing, cancellation and refunds"
  , entry "one-payment-failure" "2" .power "Google"
      "Suspend after payment failure and reasonable update opportunity"
  , entry "one-trial" "3" .effect "User"
      "Lawful trial conversion unless canceled before expiry"
  , entry "one-offer" "3" .duty "Google"
      "Disclose additional offer terms before acquisition"
  , entry "one-price" "3" .duty "Google"
      "At least 30 days notice before higher charge or defer increase"
  , entry "one-consent" "3" .effect "Google"
      "Cancel if required price consent absent"
  , entry "one-cancel" "4" .right "User"
      "Retain access through paid period unless immediate rights apply"
  , entry "one-withdraw" "4" .right "User"
      "Communicate legally available withdrawal to seller"
  , entry "one-delete" "4" .effect "User"
      "Service deletion may immediately end access"
  , entry "one-refunds" "4" .effect "User"
      "Seller refund policy; preserve mandatory rights"
  , entry "one-support" "5" .power "Google"
      "Redirect support or suspend unresolved issues after subscription ends"
  , entry "one-family-control" "6" .power "Plan manager"
      "Enable sharing and manage membership"
  , entry "one-family-data" "6" .representation "Google"
      "Disclose specified identity, backup and usage data within family"
  , entry "one-family-exit" "6" .effect "Family member"
      "Lose shared access on departure or sharing disablement"
  , entry "one-backup" "7" .permission "User"
      "Configure qualifying mobile backup"
  , entry "one-backup-loss" "7" .effect "User"
      "Possible eventual backup access loss after cancellation or suspension" ]

example : corpus.length = 24 := by decide

end Lexguard.Google.One20261001
