import Lexguard.Google.Terms20260730

namespace Lexguard.Google.Content20260730
open Terms20260730

def entry (id locator : String) (specs : List (NormKind × String × String × List String × List String)) : ClauseEntry :=
  let ref := source id locator
  { source := ref, status := .unresolved, norms := specs.map fun (k, actor, action, cond, exc) =>
    { source := ref, kind := k, actor := actor, action := action, conditions := cond, exceptions := exc } }

def corpus : List ClauseEntry :=
  [ entry "provisional-license-ownership" "Permission to use your content / License" [
      (.representation, "Google", "User retains existing intellectual property rights", [], []),
      (.permission, "Google", "Use protected user content under the specified license", ["Intellectual property permission needed"], [])]
  , entry "provisional-license-exclusions" "License / What's not covered" [
      (.effect, "Google", "License does not change privacy rights or cover public factual information or feedback", [], [])]
  , entry "provisional-license-scope" "License / Scope" [
      (.effect, "Google", "Worldwide nonexclusive license without royalties", [], [])]
  , entry "provisional-license-rights" "License / Rights" [
      (.permission, "Google", "Host, reproduce, distribute, communicate, use and adapt content", ["Within permitted purposes"], []),
      (.permission, "Google", "Publicly display, perform or publish content", ["User made it visible to others", "Within permitted purposes"], []),
      (.permission, "Google", "Sublicense to other users for service functionality or to contractors bound by consistent agreements for stated limited purposes", [], [])]
  , entry "provisional-license-purpose" "License / Purpose" [
      (.permission, "Google", "Operate and improve services, analyze content for safety, pattern recognition and personalization during transmission, receipt and storage, and develop technologies and services consistent with the terms", ["Covered content"], []),
      (.permission, "Google", "Promote services using covered user content", ["User shared content publicly"], [])]
  , entry "provisional-license-duration" "License / Duration" [
      (.effect, "Google", "License lasts while intellectual property protection subsists", [], []),
      (.duty, "Google", "Stop public availability within reasonable time following removal", ["Covered content removed"], ["Qualifying previously shared content", "Qualifying external-service search result"])] ]

-- Evaluate a particular surviving copy or display, not the whole account.
-- The contract's prior-sharing exception is interpreted narrowly for this
-- audit: the relevant copy must actually fall within that exception.
inductive PublicAvailability where
  | removedOriginal | qualifyingSharedCopy | qualifyingExternalSearchResult
  deriving Repr, DecidableEq

def publicRemovalDuty (coveredAndRemoved : Bool) (target : PublicAvailability) : Bool :=
  coveredAndRemoved && (target == .removedOriginal)

theorem originalRemovalUnaffectedByOtherCopies :
    publicRemovalDuty true .removedOriginal = true := by decide
example : publicRemovalDuty true .qualifyingSharedCopy = false := by decide
example : publicRemovalDuty true .qualifyingExternalSearchResult = false := by decide
example : publicRemovalDuty false .removedOriginal = false := by decide

end Lexguard.Google.Content20260730
