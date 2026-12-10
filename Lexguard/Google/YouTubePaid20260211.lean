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
      "Reserve termination right upon withdrawal of electronic communications consent"
  , entry "paid-priority" "9.5" .effect "User"
      "Paid terms prevail over conflicting YouTube general terms"
  , entry "paid-bank-dispute" "3.1" .prohibition "User"
      "Restrict bank disputes over scheduled recurring charges that conform to payment terms"
  , entry "paid-variable-amount" "3.1" .effect "Google"
      "Limit amount-change notices for electronic cash payment by excluding tax, bank fee and currency fee changes"
  , entry "paid-revoke-payment" "3.1" .right "User"
      "Revoke payment-method authorization by removing that method" ]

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

example : corpus.length = 21 := by decide
end Lexguard.Google.YouTubePaid20260211
