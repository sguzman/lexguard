import Lexguard.Contract
import Lexguard.California.CCPA2026

namespace Lexguard.Google.YouTubePaid20260211
open Lexguard.California.CCPA2026 (Fact)

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-paid-us", "2026-02-11-us", id,
    "https://www.youtube.com/t/terms_paidservice", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

def corpus : List ClauseEntry :=
  [ entry "paid-contract" "1.2" .effect "User"
      "Separate agreement for each paid order"
  , entry "paid-platform" "2.4" .effect "User"
      "Paid-service terms govern access even via another Google product"
  , entry "paid-virtual" "2.5" .effect "User"
      "Limited virtual-item license invalidated at account termination"
  , entry "paid-payment" "3.1" .duty "User"
      "Pay agreed price and applicable charges"
  , entry "paid-renewal" "3.1" .effect "Google"
      "Charge renewing subscriptions each billing period"
  , entry "paid-third-party" "3.1" .effect "Platform"
      "Transacting platform handles charges and payment issues"
  , entry "paid-cancel" "4.1" .right "User"
      "Cancel subscription with access through paid period"
  , entry "paid-refund" "4.2" .right "User"
      "Cancel unused purchase within seven working days subject to virtual-item exception"
  , entry "paid-defect" "4.2" .effect "Google"
      "Later refunds discretionary except defective-service policy"
  , entry "paid-license" "5" .permission "User"
      "Personal noncommercial nonexclusive use"
  , entry "paid-rental-remedy" "7.2" .duty "Google"
      "Refund or reasonable replacement for unavailable rental during rental period"
  , entry "paid-purchase-remedy" "7.2" .duty "Google"
      "Refund or reasonable replacement for purchased content unavailable in first five years"
  , entry "paid-late-remedy" "7.2" .permission "Google"
      "Discretionary replacement or full or partial refund after five years when download unavailable"
  , entry "paid-price" "7.3" .duty "Google"
      "Reasonable notice of recurring price changes except taxes"
  , entry "paid-amend" "7.4" .duty "Google"
      "Reasonable advance notice and cancellation opportunity for material changes subject to exceptions"
  , entry "paid-reject" "7.4" .effect "User"
      "Previously accepted version applies to previously purchased content if changes rejected"
  , entry "paid-electronic" "8.2" .effect "Google"
      "Reserve termination right upon declining or withdrawing consent to required electronic communications"
  , entry "paid-priority" "9.5" .effect "User"
      "Paid terms prevail over conflicting YouTube general terms"
  , entry "paid-bank-dispute" "3.1" .prohibition "User"
      "Dispute scheduled recurring transactions with bank when transactions conform to payment terms"
  , entry "paid-variable-amount" "3.1" .effect "Google"
      "Limit amount-change notices for electronic cash payment by excluding tax, bank fee and currency fee changes"
  , entry "paid-revoke-payment" "3.1" .right "User"
      "Revoke payment-method authorization by removing that method"
  , entry "paid-affiliates" "1.1" .permission "Google"
      "Use Alphabet affiliates to manage paid services"
  , entry "paid-incorporation" "1.2" .effect "User"
      "Paid orders and access governed by incorporated platform terms, usage rules and community guidelines"
  , entry "paid-accept" "1.2" .effect "User"
      "Accept paid terms again at each order; no access without acceptance"
  , entry "paid-age" "2.1" .duty "User"
      "Meet general and service-specific age requirements including shared plan members"
  , entry "paid-device" "2.2" .effect "User"
      "Access may depend on changing compatibility and usage limits"
  , entry "paid-geo" "2.3" .effect "User"
      "Availability may vary by geography"
  , entry "paid-geo-misrep" "2.3" .prohibition "User"
      "Misrepresent residence or circumvent geographic availability restrictions"
  , entry "paid-virtual-account" "2.5" .duty "User"
      "Maintain active Google account for virtual item acquisition or use"
  , entry "paid-virtual-expiry" "2.5" .representation "Google"
      "Purchased virtual items have no ordinary expiry"
  , entry "paid-virtual-transfer" "2.5" .prohibition "User"
      "Sell or transfer virtual items to others; use outside service"
  , entry "paid-virtual-cash" "2.5" .effect "User"
      "Virtual items do not represent money, credit or transferable payment value"
  , entry "paid-privacy" "2.6" .representation "Google"
      "Refer personal data handling to privacy policy"
  , entry "paid-instrument" "3.1" .duty "User"
      "Have accepted valid instrument for purchase or free offer"
  , entry "paid-recurring-auth" "3.1" .effect "Google"
      "Recurring electronic-cash debit authorization for scheduled amounts"
  , entry "paid-fallback" "3.1" .permission "Google"
      "Collect unsuccessful payment and associated charges using saved instruments"
  , entry "paid-payment-notice" "3.1" .duty "Google"
      "Notify user of inability to charge when possible"
  , entry "paid-payment-suspend" "3.1" .power "Google"
      "Suspend or cancel access if instrument not updated within reasonable time after notice"
  , entry "paid-payment-change" "3.1" .right "User"
      "Change accepted payment instrument; update at least one day before scheduled charge for next payment"
  , entry "paid-trial" "3.2" .effect "User"
      "Trial converts to recurring paid subscription unless cancelled before expiry"
  , entry "paid-discount" "3.3" .duty "Google"
      "Supply additional discount eligibility conditions before purchase"
  , entry "paid-preorder-charge" "3.4" .effect "Google"
      "Charge at release unless different timing disclosed at preorder"
  , entry "paid-preorder-cancel" "3.4" .right "User"
      "Cancel preorder before release"
  , entry "paid-preorder-notice" "3.4" .duty "Google"
      "Notify user if Google cancels preorder"
  , entry "paid-tax" "3.5" .effect "User"
      "Pay taxes Google is required to collect or pay at purchase"
  , entry "paid-cancel-no-refund" "4.1" .effect "User"
      "No unused-period refund or credit after cancellation unless refund policy provides otherwise"
  , entry "paid-refund-access" "4.2" .power "Google"
      "Terminate access following refund"
  , entry "paid-extra-refunds" "4.3" .effect "User"
      "Additional refund rights may arise from incorporated refund policy"
  , entry "paid-public-presentation" "5" .prohibition "User"
      "Use paid service in public presentation except non-infringing uses"
  , entry "paid-illegal" "6" .prohibition "User"
      "Use or attempt use for unlawful purposes"
  , entry "paid-password-share" "6" .prohibition "User"
      "Share password to enable access to another person's unpurchased service"
  , entry "paid-copy-resale" "6" .prohibition "User"
      "Copy, resell, rent or sublicense paid services to third parties"
  , entry "paid-security" "6" .prohibition "User"
      "Tamper with protection technology or assist others in doing so"
  , entry "paid-access-method" "6" .prohibition "User"
      "Access through unauthorized means"
  , entry "paid-label" "6" .prohibition "User"
      "Remove proprietary identifiers"
  , entry "paid-service-change" "7.1" .power "Google"
      "Modify service under general YouTube terms without changing stated refund-request ability"
  , entry "paid-availability" "7.2" .effect "User"
      "Content availability may change due to partner, legal or policy limits"
  , entry "paid-price-reduction" "7.3" .effect "User"
      "No price protection or refund for later price reductions or offers"
  , entry "paid-price-cancel" "7.3" .right "User"
      "Cancel before next period at increased recurring price"
  , entry "paid-amend-power" "7.4" .power "Google"
      "Amend paid terms for service, business, legal or safety reasons"
  , entry "paid-amend-accept" "7.4" .effect "User"
      "Continued access after notice period indicates acceptance of changes"
  , entry "paid-amend-new-orders" "7.4" .effect "User"
      "Rejecting changes requires ending subscriptions and foregoing further purchases"
  , entry "paid-marketing" "8.1" .effect "User"
      "Service use deemed consent to communications including marketing"
  , entry "paid-marketing-optout" "8.1" .right "User"
      "Manage marketing preferences through notification settings"
  , entry "paid-required-electronic" "8.2" .effect "User"
      "Required written records may be sent electronically"
  , entry "paid-deemed-receipt" "8.2" .effect "User"
      "Required notices treated as received on email dispatch or website or application availability"
  , entry "paid-withdraw-consent" "8.2" .right "User"
      "Contact Google to withdraw consent to electronic required communications"
  , entry "paid-prior-records" "8.2" .effect "User"
      "Withdrawal does not alter earlier electronic notices, transactions or existing financial obligations under terms"
  , entry "paid-report-content" "9.1" .procedure "User"
      "Report suspected community guideline violations through designated instructions"
  , entry "paid-support" "9.2" .procedure "User"
      "Use purchase help or customer support; mail complaints to stated address"
  , entry "paid-password-security" "9.3" .procedure "User"
      "Keep password private; avoid reuse on external applications"
  , entry "paid-entity" "9.4" .effect "User"
      "Contracting entity Google LLC except Guam and Northern Mariana Islands transactions with Google Digital Inc"
  , entry "paid-incorporated-law" "9.5" .effect "User"
      "General YouTube governing law and liability rules incorporated subject to paid-terms priority" ]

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

example : corpus.length = 73 := by decide
end Lexguard.Google.YouTubePaid20260211
