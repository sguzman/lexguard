import Lexguard.Contract
import Lexguard.California.CCPA2026

namespace Lexguard.Google.YouTubePaid20260211
open Lexguard.California.CCPA2026 (Fact)

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-paid-us", "2026-02-11-us", id,
    "https://www.youtube.com/t/terms_paidservice", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

def scopedEntry (id locator : String) (k : NormKind) (actor action : String)
    (conditions exceptions : List String) : ClauseEntry :=
  let base := entry id locator k actor action
  { base with norms := base.norms.map (fun n => { n with conditions := conditions, exceptions := exceptions }) }

def corpus : List ClauseEntry :=
  [ entry "paid-contract" "1.2" .effect "User"
      "Separate agreement for each paid order"
  , entry "paid-platform" "2.4" .effect "User"
      "Paid-service terms govern access even via another Google product"
  , scopedEntry "paid-virtual" "2.5" .effect "User"
      "Limited nontransferable item license becomes invalid on account loss and is not restored by creating another account" ["Account deleted or terminated"] []
  , entry "paid-payment" "3.1" .duty "User"
      "Pay agreed price and applicable charges"
  , scopedEntry "paid-renewal" "3.1" .effect "Google"
      "Charge stored instrument on first day of each billing period" ["Automatically renewing subscription"] []
  , entry "paid-third-party" "3.1" .effect "Platform"
      "Transacting platform handles charges and payment issues"
  , scopedEntry "paid-cancel" "4.1" .right "User"
      "Cancel renewal before current period ends; retain access until next period" ["Automatically renewing subscription"] []
  , scopedEntry "paid-refund" "4.2" .right "User"
      "Cancel and receive refund" ["Service use not started", "Request within seven working days of order completion"] ["Virtual items final unless refund policy or law requires otherwise"]
  , scopedEntry "paid-defect" "4.2" .power "Google"
      "Approve or deny later refund request" ["Request after seven working days"] ["Defective service governed by refund policy"]
  , scopedEntry "paid-license" "5" .permission "User"
      "Use paid service personally and noncommercially under nonexclusive license" ["Transaction completed or fees paid", "Comply with terms and law"] []
  , scopedEntry "paid-rental-remedy" "7.2" .duty "Google"
      "Provide refund or reasonable replacement" ["Rented content unavailable during rental period"] []
  , scopedEntry "paid-purchase-remedy" "7.2" .duty "Google"
      "Provide refund or reasonable replacement" ["Purchased content unavailable during first five years"] []
  , scopedEntry "paid-late-remedy" "7.2" .permission "Google"
      "Offer replacement or full or partial refund" ["Purchased content unavailable after five years", "Cannot download before loss, if applicable"] []
  , scopedEntry "paid-price" "7.3" .duty "Google"
      "Give reasonable notice before recurring price change applies" ["Recurring payment"] ["Change due to applicable taxes"]
  , scopedEntry "paid-amend" "7.4" .duty "Google"
      "Give reasonable advance notice and opportunity to cancel subscription" ["Material change"] ["New product or feature launch", "Urgent situation"]
  , entry "paid-reject" "7.4" .effect "User"
      "Previously accepted version applies to previously purchased content if changes rejected"
  , scopedEntry "paid-electronic" "8.2" .power "Google"
      "Terminate service" ["Consumer declines or withdraws required electronic communications consent"] []
  , entry "paid-priority" "9.5" .effect "User"
      "Paid terms prevail over conflicting YouTube general terms"
  , scopedEntry "paid-bank-dispute" "3.1" .prohibition "User"
      "Dispute recurring scheduled transactions with bank" ["Transaction corresponds to payment terms"] []
  , scopedEntry "paid-variable-amount" "3.1" .effect "Google"
      "Provide change notice only for amount variances outside enumerated categories" ["Electronic cash payment"] ["Sales tax", "Bank processing fees", "Currency exchange fees"]
  , scopedEntry "paid-revoke-payment" "3.1" .right "User"
      "Revoke authorization by removing relevant payment instrument at any time" [] []
  , entry "paid-affiliates" "1.1" .permission "Google"
      "Use Alphabet affiliates to manage paid services"
  , entry "paid-incorporation" "1.2" .effect "User"
      "Paid orders and access governed by incorporated platform terms, usage rules and community guidelines"
  , scopedEntry "paid-accept" "1.2" .effect "User"
      "Acceptance requested for every order; no use if terms not understood or not accepted" [] []
  , entry "paid-age" "2.1" .duty "User"
      "Meet general and service-specific age requirements including shared plan members"
  , entry "paid-device" "2.2" .effect "User"
      "Access may depend on changing compatibility and usage limits"
  , entry "paid-geo" "2.3" .effect "User"
      "Availability may vary by geography"
  , entry "paid-geo-misrep" "2.3" .prohibition "User"
      "Misrepresent residence or circumvent geographic availability restrictions"
  , scopedEntry "paid-virtual-account" "2.5" .duty "User"
      "Have active Google account when acquiring, receiving or using virtual items" [] []
  , scopedEntry "paid-virtual-expiry" "2.5" .representation "Google"
      "Purchased virtual items do not expire" [] ["Account deletion or termination invalidates items"]
  , entry "paid-virtual-transfer" "2.5" .prohibition "User"
      "Sell or transfer virtual items to others; use outside service"
  , entry "paid-virtual-cash" "2.5" .effect "User"
      "Virtual items do not represent money, credit or transferable payment value"
  , entry "paid-privacy" "2.6" .representation "Google"
      "Refer personal data handling to privacy policy"
  , entry "paid-instrument" "3.1" .duty "User"
      "Have accepted valid instrument for purchase or free offer"
  , scopedEntry "paid-recurring-auth" "3.1" .effect "Google"
      "Authorization to debit designated instrument for scheduled recurring charges, with amounts potentially varying by sales tax" ["Electronic cash payment"] []
  , scopedEntry "paid-fallback" "3.1" .permission "Google or service provider"
      "Collect payment and related failed-payment fees using designated or other saved instrument" ["Designated payment unsuccessful"] []
  , scopedEntry "paid-payment-notice" "3.1" .duty "Google"
      "Notify user of failed payment" ["Where possible"] []
  , scopedEntry "paid-payment-suspend" "3.1" .power "Google"
      "Cancel or suspend access" ["Instrument not updated within reasonable time after notice"] []
  , scopedEntry "paid-payment-change" "3.1" .right "User"
      "Change to an accepted instrument at any time; designation at least one day before billing is necessary to use it for the upcoming payment" [] []
  , scopedEntry "paid-trial" "3.2" .effect "User"
      "Trial converts to charged recurring subscription" ["Subscription includes trial", "Trial expired without cancellation"] []
  , scopedEntry "paid-discount" "3.3" .duty "Google"
      "Make additional discount conditions available before purchase" ["Additional conditions apply"] []
  , scopedEntry "paid-preorder-charge" "3.4" .effect "Google"
      "Charge preorder when content released" [] ["Different timing disclosed at order"]
  , entry "paid-preorder-cancel" "3.4" .right "User"
      "Cancel preorder before release"
  , entry "paid-preorder-notice" "3.4" .duty "Google"
      "Notify user if Google cancels preorder"
  , scopedEntry "paid-tax" "3.5" .effect "User"
      "Pay tax at purchase" ["Google required to collect or pay tax"] []
  , scopedEntry "paid-cancel-no-refund" "4.1" .effect "User"
      "No refund or credit for remaining period after cancellation" [] ["Refund policy provides otherwise"]
  , entry "paid-refund-access" "4.2" .power "Google"
      "Terminate access following refund"
  , entry "paid-extra-refunds" "4.3" .effect "User"
      "Additional refund rights may arise from incorporated refund policy"
  , scopedEntry "paid-public-presentation" "5" .prohibition "User"
      "Use service for public presentation even without fee" [] ["Non-infringing use"]
  , entry "paid-illegal" "6" .prohibition "User"
      "Use or attempt use for unlawful purposes"
  , entry "paid-password-share" "6" .prohibition "User"
      "Share or attempt to share account password to enable access to a service the other person did not order"
  , entry "paid-copy-resale" "6" .prohibition "User"
      "Copy, sell, rent or sublicense paid services to third parties, or attempt those acts"
  , entry "paid-security" "6" .prohibition "User"
      "Circumvent, reverse engineer, alter, disable or otherwise tamper with protection technology, encourage or help others, or attempt those acts"
  , entry "paid-access-method" "6" .prohibition "User"
      "Access or attempt access through unauthorized means"
  , entry "paid-label" "6" .prohibition "User"
      "Remove or attempt to remove proprietary notices or labels"
  , entry "paid-service-change" "7.1" .power "Google"
      "Modify service under general YouTube terms without changing stated refund-request ability"
  , entry "paid-availability" "7.2" .effect "User"
      "Content availability may change due to partner, legal or policy limits"
  , entry "paid-price-reduction" "7.3" .effect "User"
      "No price protection or refund for later price reductions or offers"
  , scopedEntry "paid-price-cancel" "7.3" .right "User"
      "Cancel before start of next period with changed price" ["Notified recurring price change"] []
  , entry "paid-amend-power" "7.4" .power "Google"
      "Amend paid terms for service, business, legal or safety reasons"
  , entry "paid-amend-accept" "7.4" .effect "User"
      "Continued access after notice period indicates acceptance of changes"
  , scopedEntry "paid-amend-new-orders" "7.4" .effect "User"
      "Reject changes by cancelling subscriptions before notice period ends and making no further orders" [] []
  , entry "paid-marketing" "8.1" .effect "User"
      "Service use deemed consent to communications including marketing"
  , entry "paid-marketing-optout" "8.1" .right "User"
      "Manage marketing preferences through notification settings"
  , entry "paid-required-electronic" "8.2" .effect "User"
      "Required written records may be sent electronically"
  , scopedEntry "paid-deemed-receipt" "8.2" .effect "User"
      "Contract treats required notices as received on email dispatch or website/application availability" [] []
  , entry "paid-withdraw-consent" "8.2" .right "User"
      "Contact Google to withdraw consent to electronic required communications"
  , scopedEntry "paid-prior-records" "8.2" .effect "User"
      "Contract asserts preservation of financial obligations, earlier records and transactions after withdrawal" [] []
  , entry "paid-report-content" "9.1" .procedure "User"
      "Report suspected community guideline violations through designated instructions"
  , entry "paid-support" "9.2" .procedure "User"
      "Use purchase help or customer support; mail complaints to stated address"
  , scopedEntry "paid-password-security" "9.3" .procedure "User"
      "Keep password confidential; avoid third-party application reuse" [] []
  , entry "paid-entity" "9.4" .effect "User"
      "Contracting entity Google LLC except Guam and Northern Mariana Islands transactions with Google Digital Inc"
  , entry "paid-incorporated-law" "9.5" .effect "User"
      "General YouTube governing law and liability rules incorporated subject to paid-terms priority"
  , entry "paid-service-definition" "1" .definition "Paid Service"
      "Paid access to platform features or content for one-time or recurring fees, including rentals, purchases, memberships and subscriptions"
  , entry "paid-provider" "1.1" .definition "Google"
      "Google LLC identified as service provider, distinct from transaction-specific contracting entity under section 9.4"
  , scopedEntry "paid-virtual-policy" "2.5" .effect "User"
      "Virtual items subject to separately maintained policy that Google may update" [] []
  , scopedEntry "paid-debit-timing" "3.1" .effect "User"
      "Electronic funds may leave the payment account on the applicable transaction date" ["Electronic cash payment"] []
  , scopedEntry "paid-payment-interruption" "3.1" .effect "User"
      "Access may be unavailable until payment instrument is updated" ["Google unable to charge"] []
  , scopedEntry "paid-trial-access" "3.2" .right "User"
      "Access to subscribed service throughout trial period" ["Subscription includes trial"] []
  , scopedEntry "paid-reserved-ip" "5" .effect "Google and licensors"
      "Retain rights, title and interests not expressly licensed to user" [] []
  , scopedEntry "paid-price-power" "7.3" .power "Google"
      "Change paid-service prices, subject to separate recurring-price notice and cancellation provisions" [] []
  , scopedEntry "paid-required-definition" "8.2" .definition "Required Communications"
      "Materials and communications that applicable law requires provider to furnish in writing" [] [] ]

inductive Remedy where
  | refundOrReplacement | discretionary | noRuleTriggered | unresolved
  deriving Repr, DecidableEq

def purchaseRemedy (unavailable withinFirstFiveYears unableToDownload : Fact) : Remedy :=
  match unavailable, withinFirstFiveYears, unableToDownload with
  | .no, _, _ => .noRuleTriggered
  | .yes, .yes, _ => .refundOrReplacement
  | .yes, .no, .yes => .discretionary
  | .yes, .no, .no => .noRuleTriggered
  | _, _, _ => .unresolved

theorem earlyLossMandatory (d : Fact) :
    purchaseRemedy .yes .yes d = .refundOrReplacement := by rfl
theorem lateLossDiscretionary :
    purchaseRemedy .yes .no .yes = .discretionary := by rfl
theorem uncertainPeriodUnresolved :
    purchaseRemedy .yes .unknown .yes = .unresolved := by rfl

example : corpus.length = 82 := by decide
end Lexguard.Google.YouTubePaid20260211
