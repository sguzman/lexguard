import Lexguard.Google.AdvertisingAudit

namespace Lexguard.Google.PartnerControls
open Lexguard.California.CCPA2026

-- Published representations, not observations of actual runtime behavior.
inductive Surface where
  | googleService | googlePartnerAd | independentAdNetwork
  deriving Repr, DecidableEq

-- Signed-in master control, assuming the account setting applies to the request.
def personalizationOffPromise (surface : Surface) (masterOff accountApplies : Fact) : Duty :=
  match surface, masterOff, accountApplies with
  | .independentAdNetwork, _, _ => .notRequiredByRule
  | _, .yes, .yes => .required
  | _, .no, _ | _, _, .no => .notRequiredByRule
  | _, _, _ => .unresolved

inductive Product where
  | customerMatch | audiencePartner | dv360CrossContext | other
  deriving Repr, DecidableEq

-- Published July 2023 California change; no conclusion for unspecified products.
def rdpAvailability (product : Product) (caCrossContext : Fact) : Fact :=
  match product, caCrossContext with
  | .customerMatch, .yes | .audiencePartner, .yes | .dv360CrossContext, .yes => .no
  | _, _ => .unknown

-- A service-provider label alone cannot establish a statutory exclusion.
def providerExclusion (contractSatisfiesLaw actualProcessingSatisfiesLaw : Fact) : Fact :=
  match contractSatisfiesLaw, actualProcessingSatisfiesLaw with
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

-- Google's RDP guidance explicitly does not extend its commitments to
-- independent third-party tracking/serving vendors.
def rdpCommitmentApplies (rdpEnabled vendorIsGoogle : Fact) : Fact :=
  match rdpEnabled, vendorIsGoogle with
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

theorem masterOffGoogle :
    personalizationOffPromise .googleService .yes .yes = .required := by rfl
theorem masterOffPartner :
    personalizationOffPromise .googlePartnerAd .yes .yes = .required := by rfl
theorem independentAdsOutsidePromise :
    personalizationOffPromise .independentAdNetwork .yes .yes = .notRequiredByRule := by rfl
theorem accountScopeUnknown :
    personalizationOffPromise .googlePartnerAd .yes .unknown = .unresolved := by rfl
theorem customerMatchCAException :
    rdpAvailability .customerMatch .yes = .no := by rfl
theorem vendorNotCovered :
    rdpCommitmentApplies .yes .no = .no := by rfl
theorem paperContractInsufficient :
    providerExclusion .yes .unknown = .unknown := by rfl
theorem actualNoncomplianceDefeatsExclusion :
    providerExclusion .yes .no = .no := by rfl

end Lexguard.Google.PartnerControls
