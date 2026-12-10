import Lexguard.Contract

namespace Lexguard.Google.YouTubeTV20260211

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-paid-us", "2026-02-11-us", id, "https://www.youtube.com/t/terms_paidservice", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected original paraphrases of product-specific addendum.
def corpus : List ClauseEntry :=
  [ entry "tv-fee" "YouTubeTV / 4" .representation "Google" "Selected plan fee covers included content; add-ons may cost extra"
  , entry "tv-instrument" "YouTubeTV / 4" .duty "User" "Keep valid payment instrument"
  , entry "tv-promo" "YouTubeTV / 5" .effect "User" "Full price after promotion ends"
  , entry "tv-household" "YouTubeTV / 6" .effect "User" "Six accounts limited to household or cohabiting family with periodic verification"
  , entry "tv-recording" "YouTubeTV / 6" .prohibition "User" "No sharing recordings"
  , entry "tv-streams" "YouTubeTV / 6" .effect "User" "Three simultaneous streams"
  , entry "tv-devices" "YouTubeTV / 6" .effect "User" "Ten device registrations monthly and thirty yearly"
  , entry "tv-ownership" "YouTubeTV / 7" .effect "User" "No programming ownership even for saved copies"
  , entry "tv-aggregated" "YouTubeTV / 8" .representation "Google" "May disclose aggregated data to partners"
  , entry "tv-location" "YouTubeTV / 8" .representation "Google" "Use location and billing signals for availability"
  , entry "tv-usage" "YouTubeTV / 8" .representation "Google" "May report usage patterns to partners"
  , entry "tv-accounts" "YouTubeTV / 8" .representation "Google" "May link accounts across access points"
  , entry "tv-marketing" "YouTubeTV / 8" .representation "Google" "Personalized recommendations and partner campaign metrics" ]

example : corpus.length = 13 := by decide

end Lexguard.Google.YouTubeTV20260211
