import Lexguard.Contract

namespace Lexguard.Google.Primetime20260211

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-paid-us", "2026-02-11-us", id, "https://www.youtube.com/t/terms_paidservice", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected original paraphrases of product-specific addendum.
def corpus : List ClauseEntry :=
  [ entry "pt-accessibility" "Primetime / 3" .duty "Google" "Provide accessibility data as legally required"
  , entry "pt-quality" "Primetime / 3" .representation "Google" "Preserve essential data and work toward minimum quality"
  , entry "pt-suspend" "Primetime / 3" .power "Google" "Suspend content access for reasons including legal orders or unauthorized use"
  , entry "pt-playback" "Primetime / 3" .permission "User" "Personal noncommercial live playback subject to law"
  , entry "pt-separate" "Primetime / 3" .right "User" "Cancel distinct channel subscriptions independently"
  , entry "pt-bundle" "Primetime / 3" .effect "User" "Cancel bundled channels as whole bundle"
  , entry "pt-devices" "Primetime / 4" .effect "User" "Concurrent device limits"
  , entry "pt-renewal" "Primetime / 5" .effect "User" "Renewal date based on first purchase"
  , entry "pt-ads" "Primetime / 6" .representation "Google" "Premium users may still see channel ads"
  , entry "pt-ownership" "Primetime / 7" .effect "User" "No proprietary programming rights"
  , entry "pt-aggregated" "Primetime / 8" .representation "Google" "May share aggregated data with partners"
  , entry "pt-location" "Primetime / 8" .representation "Google" "Location-based access checks"
  , entry "pt-usage" "Primetime / 8" .representation "Google" "May report activity patterns to partners"
  , entry "pt-selection" "Primetime / 8" .prohibition "Google" "No unauthorized interference with channel selection"
  , entry "pt-patch" "Primetime / 8" .duty "User" "Install notified security enhancements promptly"
  , entry "pt-measurement" "Primetime / 9" .representation "Google" "May permit third-party viewing measurement" ]

example : corpus.length = 16 := by decide

end Lexguard.Google.Primetime20260211
