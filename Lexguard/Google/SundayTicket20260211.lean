import Lexguard.Contract

namespace Lexguard.Google.SundayTicket20260211

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-paid-us", "2026-02-11-us", id, "https://www.youtube.com/t/terms_paidservice", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Conditions/exceptions refined in targeted source review. Not an enforceability finding.
def scopedEntry (id locator : String) (k : NormKind) (actor action : String)
    (conditions exceptions : List String) : ClauseEntry :=
  let base := entry id locator k actor action
  { base with norms := base.norms.map (fun n => { n with conditions := conditions, exceptions := exceptions }) }

-- Selected original paraphrases of product-specific addendum.
def corpus : List ClauseEntry :=
  [ scopedEntry "st-priority" "SundayTicket / 2" .effect "User" "Sunday Ticket terms control conflicting YouTube general and paid terms" [] []
  , entry "st-age" "SundayTicket / 2" .duty "User" "Purchase requires adulthood"
  , entry "st-blackout" "SundayTicket / 3" .effect "User" "Availability subject to regional blackouts and NFL programming changes"
  , entry "st-purchase" "SundayTicket / 4" .effect "User" "One-time or renewing season purchase, renewal identified at checkout"
  , entry "st-tv-access" "SundayTicket / 4.2" .effect "User" "TV add-on requires active TV plan; resumption restores access"
  , entry "st-primetime" "SundayTicket / 4.3" .effect "User" "Direct purchase does not require TV plan"
  , scopedEntry "st-location" "SundayTicket / 5" .duty "Google" "Block access after good-faith determination of unauthorized geography" [] []
  , scopedEntry "st-student" "SundayTicket / 6" .effect "User" "Student plan is prepaid and nonrenewing" ["Offer available", "Purchase via Primetime"] []
  , scopedEntry "st-student-check" "SundayTicket / 6.1" .duty "User" "Verify student eligibility and repeat for later seasons" ["Full-time higher education enrollment", "US or DC billing address"] ["International institution branch requires US or DC presence for access"]
  , entry "st-student-limit" "SundayTicket / 6.2" .effect "User" "Single device and stream, no family sharing"
  , entry "st-refund" "SundayTicket / 7" .effect "User" "Season payments generally nonrefundable; Apple refund policy applies where relevant"
  , scopedEntry "st-cancel" "SundayTicket / 8" .right "User" "Cancel next season renewal while retaining current season access" ["Automatically renewing subscription"] ["No contractual current-season refund"]
  , scopedEntry "st-installment-priority" "SundayTicket / 9" .effect "User" "Separate installment agreement controls conflicting paid terms" ["Agreement provided and accepted at purchase"] ["Section 9 otherwise governs conflicts"]
  , entry "st-address" "SundayTicket / 9.1" .duty "User" "Maintain accurate payment profile address"
  , scopedEntry "st-account-deletion" "SundayTicket / 9.1" .power "Google" "Continue installment collection or accelerate outstanding balance" ["Associated payment profile or Google account deleted"] ["Applicable law controls"]
  , entry "st-installment" "SundayTicket / 9.2" .duty "User" "Commit to full season price after first payment"
  , entry "st-noncancel" "SundayTicket / 9.2" .effect "User" "Current installment commitment not cancellable or refundable under terms"
  , scopedEntry "st-bank-dispute" "SundayTicket / 9.2" .prohibition "User" "Dispute scheduled installments with bank" ["Transaction complies with the payment terms"] []
  , entry "st-late" "SundayTicket / 9.2" .permission "Google" "Accept late or partial payments without waiving rights"
  , entry "st-method" "SundayTicket / 9.3" .right "User" "Change to another accepted payment method"
  , scopedEntry "st-method-timing" "SundayTicket / 9.3" .procedure "User" "Update payment instrument at least one day before due date" ["User wants next charge on updated instrument"] []
  , scopedEntry "st-retry" "SundayTicket / 9.4" .permission "Google" "Retry an unsuccessful installment" ["Before contractual default", "Within legal and payment network limits"] []
  , scopedEntry "st-alternate" "SundayTicket / 9.4" .permission "Google" "Charge an alternate or saved payment instrument" ["Installment unsuccessful"] []
  , scopedEntry "st-default" "SundayTicket / 9.4" .effect "User" "Installment plan enters default" ["Scheduled installment unpaid", "Google sends explicit default notice to purchase email"] []
  , scopedEntry "st-suspend" "SundayTicket / 9.4" .power "Google" "Suspend access after missed installment" ["Scheduled payment missed"] ["Applicable law", "Any offered grace period"]
  , scopedEntry "st-future-plan" "SundayTicket / 9.4" .power "Google" "Cancel installment renewal and limit future purchases to single-payment option" ["Balance not fully paid by season end"] []
  , entry "st-collection" "SundayTicket / 9.4" .power "Google" "Collect outstanding debt despite access loss; refer to collection agency"
  , scopedEntry "st-fees" "SundayTicket / 9.5" .duty "User" "Pay third-party issuer charges" ["Charges assessed by payment provider"] []
  , entry "st-account-info" "SundayTicket / 9.6" .right "User" "View payment schedule and renewal information"
  , scopedEntry "st-holder" "SundayTicket / 9.7" .effect "Credit holder" "Subject to debtor claims and defenses against seller; recovery limited to payments made" ["Holder of section 9 consumer credit"] []
  , scopedEntry "st-price" "SundayTicket / 10.2" .duty "Google" "Give reasonable notice before changed recurring pricing applies" [] []
  , entry "st-amend" "SundayTicket / 10.3" .duty "Google" "Reasonable advance notice for material changes except specified urgent or new-feature cases"
  , scopedEntry "st-arbitration" "SundayTicket / 11.1" .effect "Both parties" "Resolve covered service disputes by binding arbitration; specified third parties may enforce provision" ["Dispute relates to service or terms"] ["Section 11.2 exceptions", "Remedy severance in 11.6"]
  , entry "st-small-claims" "SundayTicket / 11.2" .right "Both parties" "Individual small claims and available agency enforcement preserved"
  , scopedEntry "st-ip" "SundayTicket / 11.2" .duty "Both parties" "File IP infringement claims in court" [] []
  , entry "st-military" "SundayTicket / 11.2" .exemption "Covered borrower" "Arbitration exclusion for MLA-covered consumer credit"
  , entry "st-aaa" "SundayTicket / 11.3" .procedure "Both parties" "AAA consumer rules"
  , scopedEntry "st-notice" "SundayTicket / 11.4" .procedure "Both parties" "Send written notice and attempt informal resolution for 60 days from receipt" ["Dispute subject to arbitration procedure"] ["Email only absent current physical address; demand routing can vary by agreement"]
  , scopedEntry "st-settlement" "SundayTicket / 11.4" .prohibition "Both parties" "Reveal settlement offer amounts to arbitrator before final ruling" [] []
  , scopedEntry "st-fees-award" "SundayTicket / 11.4" .duty "Google" "Pay prevailing user's award and reasonable arbitration counsel fees" ["Award exceeds Google's last written pre-appointment settlement offer"] []
  , scopedEntry "st-filing" "SundayTicket / 11.5" .duty "Google" "Reimburse user's filing fee" ["User initiates arbitration", "Claim at most USD 10000"] ["AAA rules control for larger claims or arbitral finding of frivolity or improper purpose"]
  , scopedEntry "st-venue" "SundayTicket / 11.5" .right "User" "Select Santa Clara or home county/parish hearing; choose documentary or telephone procedure for claims at most USD 10000" [] ["Parties may agree to other hearing location"]
  , scopedEntry "st-class" "SundayTicket / 11.6" .effect "Both parties" "Individual proceedings without class consolidation" ["To extent permitted by law"] []
  , scopedEntry "st-injunction" "SundayTicket / 11.6" .effect "Arbitrator" "Award only necessary individual injunctive relief" [] ["Section 11.6 court severance"]
  , scopedEntry "st-severance" "SundayTicket / 11.6" .procedure "Court" "Separate affected claim or remedy for specified court litigation" ["Court determines applicable law bars restriction"] ["Remaining claims and remedies stay in arbitration"]
  , scopedEntry "st-batch" "SundayTicket / 11.7" .procedure "AAA" "Administer substantially similar demands in groups of 50 with a remainder group" ["At least 50 demands against Google or covered third party", "Filed by or with help of coordinated entity or group"] []
  , entry "st-gateway" "SundayTicket / 11.8" .procedure "Court" "Decide scope, enforceability, arbitrability and interpretation of arbitration terms"
  , entry "st-confidential" "SundayTicket / 11.9" .duty "Both parties" "Protect legally confidential information with listed professional disclosures"
  , scopedEntry "st-forum" "SundayTicket / 11.10" .effect "Both parties" "FAA and compatible California law; designated court forum" [] ["Arbitrable disputes and available small claims excluded from exclusive court branch"] ]

example : corpus.length = 49 := by decide

end Lexguard.Google.SundayTicket20260211
