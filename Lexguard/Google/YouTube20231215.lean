import Lexguard.Contract

namespace Lexguard.Google.YouTube20231215

def entry (id locator : String) (k : NormKind) (actor action : String)
    (cond exc : List String := []) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-us-tos", "2023-12-15-us", id,
    "https://yt-terms.static.usercontent.goog/pdf/terms/20231215/en_us_20231215.pdf", none, locator⟩
  let norm : ContractNorm :=
    { source := ref, kind := k, actor := actor, action := action,
      conditions := cond, exceptions := exc }
  { source := ref, status := .unresolved, norms := [norm] }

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
      "Offer account content export in relevant changes" [] ["Applicable law and policies"]
  , entry "yt-owner" "Rights you Grant" .representation "YouTube"
      "Uploader retains ownership"
  , entry "yt-license" "License to YouTube" .permission "YouTube"
      "Nonexclusive transferable license for service and business purposes"
  , entry "yt-other-license" "License to Other Users" .permission "User"
      "Use uploader content only through enabled service features"
  , entry "yt-duration" "Duration of License" .effect "YouTube"
      "License continues for commercially reasonable period after deletion"
  , entry "yt-server-copy" "Duration of License" .permission "YouTube"
      "Retain deleted video server copies but not publicly use those copies"
  , entry "yt-monetize" "Right to Monetize" .permission "YouTube"
      "Monetize uploads without payment entitlement under this agreement"
  , entry "yt-remove" "Removing Your Content" .right "User"
      "Remove content and optionally export a copy"
  , entry "yt-takedown" "Removal of Content By YouTube" .power "YouTube"
      "Remove content for breach or potential harm"
  , entry "yt-takedown-notice" "Removal of Content By YouTube" .duty "YouTube"
      "Notify with reasons subject to enumerated exceptions"
  , entry "yt-strikes" "Community Guidelines Strikes" .power "YouTube"
      "Restrict or remove channel based on strikes"
  , entry "yt-strike-appeal" "Community Guidelines Strikes" .right "User"
      "Appeal erroneous strike"
  , entry "yt-repeat" "Copyright Protection" .power "YouTube"
      "Terminate repeat infringers in appropriate circumstances"
  , entry "yt-exit" "Terminations by You" .right "User"
      "Stop use or delete service with optional export"
  , entry "yt-suspend" "Terminations and Suspensions by YouTube" .power "YouTube"
      "Suspend for material or repeated breach, legal requirement or reasonably believed harm"
  , entry "yt-notice" "Notice for Termination or Suspension" .duty "YouTube"
      "Notify with reasons subject to enumerated exceptions"
  , entry "yt-appeal" "Effect of Account Suspension or Termination" .right "User"
      "Appeal erroneous termination"
  , entry "yt-software" "Downloadable Software" .permission "User"
      "Use nonexclusive software license subject to additional terms"
  , entry "yt-oss" "Open Source" .effect "User"
      "Open source licenses may override restrictions"
  , entry "yt-warranty" "Warranty Disclaimer" .effect "YouTube"
      "Disclaim warranties subject to law and express commitments"
  , entry "yt-loss" "Limitation of Liability" .effect "YouTube"
      "Exclude specified losses subject to mandatory law"
  , entry "yt-cap" "Limitation of Liability" .effect "YouTube"
      "Aggregate cap greater of $500 or revenue paid to user in preceding twelve months"
  , entry "yt-indemnity" "Indemnity" .duty "User"
      "Indemnify for enumerated claims subject to law; survives termination"
  , entry "yt-amend" "Changing this Agreement" .duty "YouTube"
      "Advance notice and review of material changes subject to new product and urgency exceptions"
  , entry "yt-survival" "Continuation of this Agreement" .effect "User"
      "Specified legal terms and licenses survive exit"
  , entry "yt-severance" "Severance" .effect "User"
      "Unenforceability of one term does not invalidate others"
  , entry "yt-law" "Governing Law" .effect "User"
      "California law and Santa Clara County courts"
  , entry "yt-deadline" "Limitation on Legal Action" .effect "User"
      "Assert one-year deadline after accrual" ]

example : corpus.length = 35 := by decide

end Lexguard.Google.YouTube20231215
