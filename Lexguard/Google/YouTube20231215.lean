import Lexguard.Contract

namespace Lexguard.Google.YouTube20231215

def entry (id locator : String) (k : NormKind) (actor action : String)
    (cond exc : List String := []) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-us-tos", "2023-12-15-en-country-unverified", id,
    "https://www.youtube.com/t/terms", none, locator⟩
  { source := ref, status := .unresolved, norms := [{ source := ref, kind := k,
    actor := actor, action := action, conditions := cond, exceptions := exc }] }

def corpus : List ClauseEntry :=
  [ entry "yt-incorporation" "Applicable Terms" .effect "Google and user"
      "Incorporate specified policies; other references informational"
  , entry "yt-age" "Age Requirements" .prohibition "User"
      "Ordinarily require minimum age thirteen" [] ["Parent-enabled child access"]
  , entry "yt-parent" "Permission by Parent or Guardian" .representation "Minor"
      "Represent parental permission"
  , entry "yt-hosting" "Content on the Service" .effect "Google"
      "Disclaim obligation to host content"
  , entry "yt-personal-use" "Permissions and Restrictions" .permission "User"
      "Personal viewing and permitted embedding"
  , entry "yt-automation" "Permissions and Restrictions / 3" .prohibition "User"
      "Restrict automated access" [] ["Authorized public search indexing", "Prior written permission"]
  , entry "yt-change" "Develop, Improve and Update the Service" .duty "Google"
      "Give reasonable advance warning for materially adverse service changes" [] ["Urgency"]
  , entry "yt-export" "Develop, Improve and Update the Service" .duty "Google"
      "Offer account content export in relevant changes" [] ["Applicable law and policies"] ]

example : corpus.length = 8 := by decide

end Lexguard.Google.YouTube20231215
