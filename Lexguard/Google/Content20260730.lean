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
      (.permission, "Google", "Sublicense to other users or qualified contractors", ["Recipient-specific limits and purposes"], [])]
  , entry "provisional-license-purpose" "License / Purpose" [
      (.permission, "Google", "Operate, improve and develop services and technologies, including automated analysis", ["Consistent with terms"], []),
      (.permission, "Google", "Promote services with public user content", ["Public sharing"], [])]
  , entry "provisional-license-duration" "License / Duration" [
      (.effect, "Google", "License lasts while intellectual property protection subsists", [], []),
      (.duty, "Google", "Stop public availability within reasonable time following removal", ["Covered content removed"], ["Prior sharing with others", "Availability through other companies' services and search results"])] ]

-- Fully specified scenario; not a general privacy or deletion rule.
def publicRemovalDuty (removed previouslyShared externalAvailability : Bool) : Bool :=
  removed && !previouslyShared && !externalAvailability

example : publicRemovalDuty true false false = true := by decide
example : publicRemovalDuty true true false = false := by decide
example : publicRemovalDuty true false true = false := by decide

end Lexguard.Google.Content20260730
