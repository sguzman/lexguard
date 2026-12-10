import Lexguard.Contract

namespace Lexguard.Google.SundayTicket20260211

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-paid-us", "2026-02-11-us", id, "https://www.youtube.com/t/terms_paidservice", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected original paraphrases of product-specific addendum.
def corpus : List ClauseEntry :=
  [ entry "st-priority" "SundayTicket / 2" .effect "User" "Sunday Ticket terms override conflicting general paid terms"
  , entry "st-age" "SundayTicket / 2" .duty "User" "Purchase requires adulthood"
  , entry "st-blackout" "SundayTicket / 3" .effect "User" "Availability subject to regional blackouts and NFL programming changes"
  , entry "st-purchase" "SundayTicket / 4" .effect "User" "One-time or renewing season purchase, renewal identified at checkout"
  , entry "st-tv-access" "SundayTicket / 4.2" .effect "User" "TV add-on requires active TV plan; resumption restores access"
  , entry "st-primetime" "SundayTicket / 4.3" .effect "User" "Direct purchase does not require TV plan"
  , entry "st-location" "SundayTicket / 5" .power "Google" "Block access based on good-faith location determination"
  , entry "st-student" "SundayTicket / 6" .effect "User" "Student plan prepaid and nonrenewing"
  , entry "st-student-check" "SundayTicket / 6.1" .duty "User" "Third-party eligibility verification for each season"
  , entry "st-student-limit" "SundayTicket / 6.2" .effect "User" "Single device and stream, no family sharing"
  , entry "st-refund" "SundayTicket / 7" .effect "User" "Season payments generally nonrefundable; Apple refund policy applies where relevant"
  , entry "st-cancel" "SundayTicket / 8" .right "User" "Stop renewal before next season without current-season refund"
  , entry "st-installment-priority" "SundayTicket / 9" .effect "User" "Separate accepted retail installment agreement prevails over paid terms"
  , entry "st-address" "SundayTicket / 9.1" .duty "User" "Maintain accurate payment profile address"
  , entry "st-account-deletion" "SundayTicket / 9.1" .power "Google" "Continue scheduled charges or accelerate balance after account deletion subject to law"
  , entry "st-installment" "SundayTicket / 9.2" .duty "User" "Commit to full season price after first payment"
  , entry "st-noncancel" "SundayTicket / 9.2" .effect "User" "Current installment commitment not cancellable or refundable under terms"
  , entry "st-bank-dispute" "SundayTicket / 9.2" .prohibition "User" "No bank dispute of installments conforming to payment terms"
  , entry "st-late" "SundayTicket / 9.2" .permission "Google" "Accept late or partial payments without waiving rights"
  , entry "st-method" "SundayTicket / 9.3" .right "User" "Change to another accepted payment method"
  , entry "st-method-timing" "SundayTicket / 9.3" .duty "User" "Change method at least one day before payment to ensure updated billing"
  , entry "st-retry" "SundayTicket / 9.4" .permission "Google" "Retry failed payment within legal and payment-system limits"
  , entry "st-alternate" "SundayTicket / 9.4" .permission "Google" "Collect installment using alternative or saved payment methods"
  , entry "st-default" "SundayTicket / 9.4" .effect "User" "Default requires missed payment and formal email notice"
  , entry "st-suspend" "SundayTicket / 9.4" .power "Google" "Suspend access after missed payment subject to applicable law and grace period"
  , entry "st-future-plan" "SundayTicket / 9.4" .power "Google" "Cancel installment renewal and require future single payment following unpaid season balance"
  , entry "st-collection" "SundayTicket / 9.4" .power "Google" "Collect outstanding debt despite access loss; refer to collection agency"
  , entry "st-fees" "SundayTicket / 9.5" .duty "User" "Bear third-party payment fees"
  , entry "st-account-info" "SundayTicket / 9.6" .right "User" "View payment schedule and renewal information"
  , entry "st-holder" "SundayTicket / 9.7" .effect "Credit holder" "Subject to seller-related claims and defenses; recovery capped at amounts paid under notice"
  , entry "st-price" "SundayTicket / 10.2" .duty "Google" "Recurring price changes only after reasonable notice"
  , entry "st-amend" "SundayTicket / 10.3" .duty "Google" "Reasonable advance notice for material changes except specified urgent or new-feature cases"
  , entry "st-arbitration" "SundayTicket / 11.1" .effect "Both parties" "Binding individual arbitration for covered disputes and listed beneficiaries"
  , entry "st-small-claims" "SundayTicket / 11.2" .right "Both parties" "Individual small claims and available agency enforcement preserved"
  , entry "st-ip" "SundayTicket / 11.2" .effect "Both parties" "IP infringement claims in court"
  , entry "st-military" "SundayTicket / 11.2" .exemption "Covered borrower" "Arbitration exclusion for MLA-covered consumer credit"
  , entry "st-aaa" "SundayTicket / 11.3" .procedure "Both parties" "AAA consumer rules"
  , entry "st-notice" "SundayTicket / 11.4" .procedure "Both parties" "Written dispute notice and sixty-day informal resolution interval"
  , entry "st-settlement" "SundayTicket / 11.4" .prohibition "Both parties" "Do not disclose settlement amounts to arbitrator before award"
  , entry "st-fees-award" "SundayTicket / 11.4" .duty "Google" "Pay reasonable arbitration attorney fees if award exceeds last written offer"
  , entry "st-filing" "SundayTicket / 11.5" .duty "Google" "Reimburse filing fee for claims up to 10000 dollars subject to improper-purpose branch"
  , entry "st-venue" "SundayTicket / 11.5" .right "User" "Choose Santa Clara or current home county; small claims amount permits documents or phone hearing"
  , entry "st-class" "SundayTicket / 11.6" .effect "Both parties" "Individual claims and no class consolidation to lawful extent"
  , entry "st-injunction" "SundayTicket / 11.6" .effect "Arbitrator" "Limit injunction to individual claimant"
  , entry "st-severance" "SundayTicket / 11.6" .procedure "Court" "Sever legally unenforceable remedy restrictions to Santa Clara courts"
  , entry "st-batch" "SundayTicket / 11.7" .procedure "AAA" "Coordinate substantially similar demands in batches of fifty when at least fifty filed"
  , entry "st-gateway" "SundayTicket / 11.8" .procedure "Court" "Decide scope, enforceability, arbitrability and interpretation of arbitration terms"
  , entry "st-confidential" "SundayTicket / 11.9" .duty "Both parties" "Protect legally confidential information with listed professional disclosures"
  , entry "st-forum" "SundayTicket / 11.10" .effect "Both parties" "FAA and compatible California law; specified court forum" ]

example : corpus.length = 49 := by decide

end Lexguard.Google.SundayTicket20260211
