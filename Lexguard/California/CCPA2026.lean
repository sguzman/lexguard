namespace Lexguard.California.CCPA2026

-- Source: CPPA consolidated statute effective 2026-01-01.
-- Partial rules; inputs encode externally established facts, not presumed facts.
inductive Fact where
  | yes | no | unknown
  deriving Repr, DecidableEq

inductive Duty where
  | required | notRequiredByRule | unresolved
  deriving Repr, DecidableEq

-- §1798.105(a),(c)(1),(d): retention exception must be established per item.
def deletionDuty (covered collectedFromConsumer verifiable retentionException : Fact) : Duty :=
  match covered, collectedFromConsumer, verifiable, retentionException with
  | .no, _, _, _ | _, .no, _, _ | _, _, .no, _ => .notRequiredByRule
  | .yes, .yes, .yes, .yes => .notRequiredByRule
  | .yes, .yes, .yes, .no => .required
  | _, _, _, _ => .unresolved

-- §1798.105(c)(1): separate downstream notice from local deletion.
def thirdPartyNotice (base : Duty) (soldOrShared impossibleOrDisproportionate : Fact) : Duty :=
  match base, soldOrShared, impossibleOrDisproportionate with
  | .notRequiredByRule, _, _ | _, .no, _ => .notRequiredByRule
  | .required, .yes, .yes => .notRequiredByRule
  | .required, .yes, .no => .required
  | _, _, _ => .unresolved

-- §1798.140(ah): money is deliberately not an input.
def sharing (personalInformation thirdParty crossContext statutoryExclusion : Fact) : Fact :=
  match personalInformation, thirdParty, crossContext, statutoryExclusion with
  | .no, _, _, _ | _, .no, _, _ | _, _, .no, _ | _, _, _, .yes => .no
  | .yes, .yes, .yes, .no => .yes
  | _, _, _, _ => .unknown

-- §1798.120(d): adult opt-out branch only; evaluate after applicable implementation period.
def stopSaleSharing (covered saleOrSharing optOutReceived subsequentValidConsent : Fact) : Duty :=
  match covered, saleOrSharing, optOutReceived, subsequentValidConsent with
  | .no, _, _, _ | _, .no, _, _ | _, _, .no, _ => .notRequiredByRule
  | .yes, .yes, .yes, .yes => .notRequiredByRule
  | .yes, .yes, .yes, .no => .required
  | _, _, _, _ => .unresolved

-- §1798.140(h): broad terms acceptance alone is not consent.
def broadTermsOnlyConsent : Fact := .no

theorem deletionWithoutException :
    deletionDuty .yes .yes .yes .no = .required := by rfl
theorem unknownRetentionUnresolved :
    deletionDuty .yes .yes .yes .unknown = .unresolved := by rfl
theorem noticeRequired :
    thirdPartyNotice .required .yes .no = .required := by rfl
theorem crossContextSharing :
    sharing .yes .yes .yes .no = .yes := by rfl
theorem optOutWithoutLaterConsent :
    stopSaleSharing .yes .yes .yes .no = .required := by rfl
theorem broadTermsDoNotReverseOptOut :
    stopSaleSharing .yes .yes .yes broadTermsOnlyConsent = .required := by rfl

example : sharing .yes .unknown .yes .no = .unknown := by decide
example : stopSaleSharing .yes .yes .yes .unknown = .unresolved := by decide
example : thirdPartyNotice .required .yes .yes = .notRequiredByRule := by decide

end Lexguard.California.CCPA2026
