import Lexguard.Contract

namespace Lexguard.Google.Primetime20260211

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-paid-us", "2026-02-11-us", id, "https://www.youtube.com/t/terms_paidservice", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

def scopedEntry (id locator : String) (k : NormKind) (actor action : String)
    (conditions exceptions : List String) : ClauseEntry :=
  let base := entry id locator k actor action
  { base with norms := base.norms.map (fun n => { n with conditions := conditions, exceptions := exceptions }) }

-- Selected original paraphrases of product-specific addendum.
def corpus : List ClauseEntry :=
  [ entry "pt-accessibility" "Primetime / 3" .duty "Google" "Provide accessibility data as legally required"
  , scopedEntry "pt-quality" "Primetime / 3" .representation "Google" "Preserve essential data; undertake efforts to meet audio/video quality thresholds" [] []
  , scopedEntry "pt-suspend" "Primetime / 3" .power "Google" "Suspend access in whole or part for any reason, including specified legal or unauthorized-use grounds" [] []
  , scopedEntry "pt-playback" "Primetime / 3" .permission "User" "Personal noncommercial live playback" ["Permitted by applicable law"] ["Group viewing excluded"]
  , scopedEntry "pt-separate" "Primetime / 3" .right "User" "Cancel a channel subscription independently" [] ["Bundled channels require whole-bundle cancellation"]
  , entry "pt-bundle" "Primetime / 3" .effect "User" "Cancel bundled channels as whole bundle"
  , entry "pt-devices" "Primetime / 4" .effect "User" "Concurrent device limits"
  , entry "pt-renewal" "Primetime / 5" .effect "User" "Renewal date based on first purchase"
  , entry "pt-ads" "Primetime / 6" .representation "Google" "Premium users may still see channel ads"
  , entry "pt-ownership" "Primetime / 7" .effect "User" "No proprietary programming rights"
  , scopedEntry "pt-aggregated" "Primetime / 8" .representation "Google" "Possible aggregate data disclosure to content partners" ["Privacy policy governs"] []
  , entry "pt-location" "Primetime / 8" .representation "Google" "Location-based access checks"
  , scopedEntry "pt-usage" "Primetime / 8" .representation "Google" "May monitor/report activity and inactivity to channel partners" ["In accordance with privacy policy"] []
  , scopedEntry "pt-selection" "Primetime / 8" .prohibition "Google" "Interfere with or enable interference with channel selection" [] ["Subscriber specifically authorizes"]
  , scopedEntry "pt-patch" "Primetime / 8" .duty "User" "Promptly implement security enhancements" ["Notified of availability"] []
  , entry "pt-measurement" "Primetime / 9" .representation "Google" "May permit third-party viewing measurement" ]

example : corpus.length = 16 := by decide

end Lexguard.Google.Primetime20260211
