import Lexguard.Google.CaliforniaDisclosures

namespace Lexguard.Google.AdvertisingAudit
open Lexguard.California.CCPA2026
open Lexguard.Google.CaliforniaDisclosures (Finding compareNoSharing)

-- Narrow consent definition, not a full procedural compliance decision.
structure ConsentFacts where
  affirmative : Fact
  freelyGiven : Fact
  specificPurpose : Fact
  informed : Fact
  unambiguous : Fact
  broadTermsOnly : Fact
  darkPattern : Fact
  deriving Repr, DecidableEq

def consent (f : ConsentFacts) : Fact :=
  if [f.affirmative, f.freelyGiven, f.specificPurpose, f.informed, f.unambiguous].contains .no ||
      [f.broadTermsOnly, f.darkPattern].contains .yes then .no
  else if [f.affirmative, f.freelyGiven, f.specificPurpose, f.informed, f.unambiguous].all (· == .yes) &&
      [f.broadTermsOnly, f.darkPattern].all (· == .no) then .yes
  else .unknown

def allPositive : ConsentFacts := ⟨.yes, .yes, .yes, .yes, .yes, .no, .no⟩

theorem broadTermsInsufficient :
    consent { allPositive with broadTermsOnly := .yes } = .no := by decide
theorem darkPatternInvalidates :
    consent { allPositive with darkPattern := .yes } = .no := by decide
theorem unspecifiedPurposeUnresolved :
    consent { allPositive with specificPurpose := .unknown } = .unknown := by decide
theorem allModeledElements :
    consent allPositive = .yes := by decide

-- The fact that a second service is involved does not establish a third party.
-- For a documented partner collection, determine who disclosed or made data
-- available, rather than assuming collection by the partner is a Google transfer.
structure Flow where
  inStatementScope : Fact
  personalInformation : Fact
  googleMadeAvailable : Fact
  thirdParty : Fact
  crossContextAdvertising : Fact
  exclusion : Fact
  deriving Repr, DecidableEq

def classify (f : Flow) : Fact :=
  match f.googleMadeAvailable with
  | .no => .no
  | .yes => sharing f.personalInformation f.thirdParty f.crossContextAdvertising f.exclusion
  | .unknown =>
      if sharing f.personalInformation f.thirdParty f.crossContextAdvertising f.exclusion == .no
      then .no else .unknown

def compare (f : Flow) : Finding :=
  compareNoSharing f.inStatementScope (classify f)

-- Documented policy categories, not independently observed transfers.
def internalSameEntity : Flow := ⟨.yes, .yes, .yes, .no, .yes, .unknown⟩
def partnerCookieCollection : Flow := ⟨.unknown, .unknown, .unknown, .unknown, .unknown, .unknown⟩
def incomingPartnerTelemetry : Flow := ⟨.yes, .unknown, .no, .unknown, .unknown, .unknown⟩
def hypotheticalOutgoingSharing : Flow := ⟨.yes, .yes, .yes, .yes, .yes, .no⟩

theorem internalSameEntityNotSharing : classify internalSameEntity = .no := by decide
theorem incomingNotOutgoing : classify incomingPartnerTelemetry = .no := by decide
theorem partnerCollectionUnresolved : compare partnerCookieCollection = .unresolved := by decide
theorem qualifyingOutgoingContradiction : compare hypotheticalOutgoingSharing = .conditionalContradiction := by decide
theorem invalidConsentCannotReverseOptOut :
    stopSaleSharing .yes .yes .yes (consent { allPositive with darkPattern := .yes }) = .required := by decide

end Lexguard.Google.AdvertisingAudit
