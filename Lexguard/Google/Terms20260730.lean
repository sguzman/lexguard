import Lexguard.Contract

/-!
First reviewed-source transcription of Google US general terms, effective 2026-07-30.
Source locator and version are observed; raw byte hash and offsets are still pending.
Original paraphrases. Models describe claimed contractual obligations, not legal validity.
-/
namespace Lexguard.Google.Terms20260730

def source (id locator : String) : ClauseRef :=
  { documentId := "google-us-tos"
    versionId := "2026-07-30-us"
    clauseId := id
    sourceUrl := "https://policies.google.com/terms?hl=en-US"
    locator := locator }

def serviceChanges : ClauseRef :=
  source "provisional-service-change-notice"
    "Your relationship with Google / What you can expect from us / Develop, improve, and update Google services / final paragraph"

def amendments : ClauseRef :=
  source "provisional-terms-amendment-notice"
    "About these terms / material amendment paragraph"

def governingLaw : ClauseRef :=
  source "provisional-governing-law"
    "Settling disputes, governing law, and courts / governing law paragraph"

def reservedRights : ClauseRef :=
  source "provisional-nonwaivable-rights"
    "About these terms / first paragraph"

def serviceNoticeNorm : ContractNorm :=
  { source := serviceChanges
    kind := .duty
    actor := "Google"
    action := "Provide reasonable prior notice"
    conditions := ["Material service change negatively affecting use, or discontinuation"]
    exceptions := ["Urgent situation; examples are nonexhaustive"]
    jurisdictionScope := some "US agreement" }

def exportNorm : ContractNorm :=
  { source := serviceChanges
    kind := .duty
    actor := "Google"
    action := "Provide an opportunity to export account content via Takeout"
    conditions := ["Scope and relation to service change require review"]
    exceptions := ["Subject to applicable law and policies"]
    jurisdictionScope := some "US agreement" }

def amendmentNoticeNorm : ContractNorm :=
  { source := amendments
    kind := .duty
    actor := "Google"
    action := "Provide reasonable advance notice and an opportunity to review amendments"
    conditions := ["Material amendment to general or additional terms"]
    exceptions := ["New service or feature launch", "Urgent situation"]
    jurisdictionScope := some "US agreement" }

def lawNorm : ContractNorm :=
  { source := governingLaw
    kind := .effect
    actor := "Google and user"
    action := "Specify California law for covered terms and related disputes"
    jurisdictionScope := some "US agreement; contractual choice, not adjudicated applicability" }

def forumNorm : ContractNorm :=
  { source := governingLaw
    kind := .effect
    actor := "Google and user"
    action := "Specify exclusive federal or state courts in Santa Clara County and consent to personal jurisdiction"
    jurisdictionScope := some "US agreement; contractual choice, not adjudicated enforceability" }

def rightsNorm : ContractNorm :=
  { source := reservedRights
    kind := .representation
    actor := "Google"
    action := "Express intent not to restrict legally nonwaivable rights"
    jurisdictionScope := some "US agreement" }

def provisionalCorpus : List ClauseEntry :=
  [ { source := serviceChanges, status := .unresolved, norms := [serviceNoticeNorm, exportNorm] }
  , { source := amendments, status := .unresolved, norms := [amendmentNoticeNorm] }
  , { source := governingLaw, status := .unresolved, norms := [lawNorm, forumNorm] }
  , { source := reservedRights, status := .unresolved, norms := [rightsNorm] } ]

/-- Facts are fully specified in a hypothetical scenario. Unknown is not false. -/
structure ServiceFacts where
  materialChange : Bool
  negativeImpact : Bool
  discontinued : Bool
  urgent : Bool
  deriving Repr, DecidableEq

def serviceNoticeRequired (f : ServiceFacts) : Bool :=
  ((f.materialChange && f.negativeImpact) || f.discontinued) && !f.urgent

structure AmendmentFacts where
  materialAmendment : Bool
  newServiceOrFeature : Bool
  urgent : Bool
  deriving Repr, DecidableEq

def amendmentNoticeAndReviewRequired (f : AmendmentFacts) : Bool :=
  f.materialAmendment && !f.newServiceOrFeature && !f.urgent

/-- Conditional model: a lack of required notice is a modeled breach of this promise,
not automatically a violation of any statute, or proof that a real event occurred. -/
def modeledServiceNoticeBreach (f : ServiceFacts) (reasonableAdvanceNotice : Bool) : Bool :=
  serviceNoticeRequired f && !reasonableAdvanceNotice

theorem urgentServiceException (f : ServiceFacts) (h : f.urgent = true) :
    serviceNoticeRequired f = false := by
  simp [serviceNoticeRequired, h]

theorem nonurgentDiscontinuation (f : ServiceFacts)
    (hd : f.discontinued = true) (hu : f.urgent = false) :
    serviceNoticeRequired f = true := by
  simp [serviceNoticeRequired, hd, hu]

theorem launchAmendmentException (f : AmendmentFacts) (h : f.newServiceOrFeature = true) :
    amendmentNoticeAndReviewRequired f = false := by
  simp [amendmentNoticeAndReviewRequired, h]

example : serviceNoticeRequired ⟨true, true, false, false⟩ = true := by decide
example : serviceNoticeRequired ⟨true, false, false, false⟩ = false := by decide
example : serviceNoticeRequired ⟨false, false, true, false⟩ = true := by decide
example : serviceNoticeRequired ⟨true, true, false, true⟩ = false := by decide
example : modeledServiceNoticeBreach ⟨true, true, false, false⟩ false = true := by decide
example : modeledServiceNoticeBreach ⟨true, true, false, false⟩ true = false := by decide
example : amendmentNoticeAndReviewRequired ⟨true, false, false⟩ = true := by decide
example : amendmentNoticeAndReviewRequired ⟨true, true, false⟩ = false := by decide

/-- Check that norm records point to their own clause, and that provisional records
do not falsely claim byte-level verification. -/
set_option maxRecDepth 4096 in
example : provisionalCorpus.all
    (fun c => c.source.contentSha256.isNone &&
      c.norms.all (fun n => n.source == c.source)) = true := by decide

end Lexguard.Google.Terms20260730
