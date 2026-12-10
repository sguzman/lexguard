import Lexguard.Contract

namespace Lexguard.Google.YouTubeTV20260211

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
  [ scopedEntry "tv-fee" "YouTubeTV / 4" .representation "Google" "No additional fee or surcharge for included plan content" [] ["Optional extra content/packages"]
  , scopedEntry "tv-instrument" "YouTubeTV / 4" .duty "User" "Maintain current valid payment instrument" ["Continued content access"] []
  , scopedEntry "tv-promo" "YouTubeTV / 5" .effect "User" "Pay standard plan price after promotion" ["Promotion expired"] []
  , scopedEntry "tv-household" "YouTubeTV / 6" .effect "User" "Primary plus five shared accounts; shared users must reside together" ["Electronic check-ins every 30–90 days"] []
  , scopedEntry "tv-recording" "YouTubeTV / 6" .prohibition "User" "Share recordings with anyone" [] []
  , scopedEntry "tv-streams" "YouTubeTV / 6" .effect "User" "Concurrent stream limit of three" [] ["Section 8 anticipates possible different home-stream limits"]
  , scopedEntry "tv-devices" "YouTubeTV / 6" .effect "User" "Register at most 10 devices per calendar month and 30 per calendar year per account" [] []
  , entry "tv-ownership" "YouTubeTV / 7" .effect "User" "No programming ownership even for saved copies"
  , scopedEntry "tv-aggregated" "YouTubeTV / 8" .representation "Google" "Possible aggregate data disclosure to content partners" ["Privacy policy governs"] []
  , scopedEntry "tv-location" "YouTubeTV / 8" .representation "Google" "Use location to determine and grant content access; optional signup and billing signals" [] []
  , scopedEntry "tv-usage" "YouTubeTV / 8" .representation "Google" "May monitor/report activity and inactivity to content partners" ["In accordance with privacy policy"] []
  , scopedEntry "tv-accounts" "YouTubeTV / 8" .representation "Google" "Possible linkage of subscriber-owned accounts for personalization" [] []
  , scopedEntry "tv-marketing" "YouTubeTV / 8" .representation "Google" "Personalized recommendations and possible partner metrics distribution" ["Within privacy policy scope"] [] ]

example : corpus.length = 13 := by decide

end Lexguard.Google.YouTubeTV20260211
