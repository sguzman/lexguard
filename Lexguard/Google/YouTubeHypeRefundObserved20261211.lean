import Lexguard.Contract

namespace Lexguard.Google.YouTubeHypeRefundObserved20261211

-- Observed Help text, not a statutory deadline or adjudication.
def entry (sourceId url id locator : String) (kind : NormKind) (actor action : String) (conditions exceptions : List String) : ClauseEntry :=
  let ref : ClauseRef := { documentId := sourceId, versionId := "observed-2026-12-11-en", clauseId := id, sourceUrl := url, locator := locator }
  { source := ref, status := .unresolved, norms := [{ source := ref, kind := kind, actor := actor, action := action, conditions := conditions, exceptions := exceptions }] }

def corpus : List ClauseEntry :=
  [ entry "youtube-hype-help" "https://support.google.com/youtube/answer/15333273?hl=en" "yh-free-quota" "Hype availability" .representation "Google" "Offer three free Hype actions per week; reset Monday at local midnight" ["Eligible location"] []
  , entry "youtube-hype-help" "https://support.google.com/youtube/answer/15333273?hl=en" "yh-free-eligibility" "Eligibility" .effect "Viewer" "General Hype description specifies long-form uploads from the last seven days and creators with 500 to 500000 subscribers" [] []
  , entry "youtube-hype-refunds" "https://support.google.com/youtube/answer/15604097?hl=en" "yh-voluntary-final" "Refunds for hyped videos" .representation "Google" "Describe voluntary Hype payments as nonrefundable" [] []
  , entry "youtube-hype-refunds" "https://support.google.com/youtube/answer/15604097?hl=en" "yh-unauthorized-report" "Refunds for hyped videos" .procedure "Viewer" "Report an unauthorized Hype charge" ["Unauthorized charge"] []
  , entry "youtube-paid-refund-help" "https://support.google.com/youtube/answer/1286015" "yr-defect-eligibility" "Request a refund for YouTube paid products" .representation "Google" "Failure of purchased videos or features as described may qualify for refund" [] []
  , entry "youtube-paid-refund-help" "https://support.google.com/youtube/answer/1286015" "yr-granted-refund" "Request a refund for YouTube paid products" .effect "Viewer" "Granted refund removes content access and returns payment" ["Refund granted"] []
  , entry "youtube-apple-refund-help" "https://support.google.com/youtube/answer/12015912?hl=en" "yr-apple-route" "Refunds for YouTube purchases made through Apple" .procedure "Viewer" "App Store purchases require Apple refund authorization; direct refund requests to Apple" ["Apple purchase or billing"] []
  , entry "youtube-unauthorized-charge-help" "https://support.google.com/youtube/answer/9545212?hl=en" "yr-unauthorized-window" "Report an unauthorized charge" .procedure "Viewer" "Report unrecognized YouTube digital purchase to support within 120 days" ["Confirmed YouTube charge not made by user or known person"] []
  , entry "youtube-unauthorized-charge-help" "https://support.google.com/youtube/answer/9545212?hl=en" "yr-accidental-refund" "Report an unauthorized charge" .procedure "Viewer" "Use refund request path for nonfraudulent accidental unauthorized charges" [] [] ]

example : corpus.length = 9 := by decide

end Lexguard.Google.YouTubeHypeRefundObserved20261211
