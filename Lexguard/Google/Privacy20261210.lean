import Lexguard.Contract

namespace Lexguard.Google.Privacy20261210

-- Current version-specific selected representations; no statutory permission inferred.
def entry (id locator action : String) (conditions : List String) : ClauseEntry :=
  let ref : ClauseRef := { documentId := "google-us-privacy-20261210", versionId := "2026-12-10-us", clauseId := id, sourceUrl := "https://policies.google.com/privacy?hl=en-US", locator := locator }
  { source := ref, status := .unresolved, norms := [{ source := ref, kind := .representation, actor := "Google", action := action, conditions := conditions }] }

def corpus : List ClauseEntry :=
  [ entry "p261210-account-input" "Things you create or provide to us" "Collect user-supplied identifiers and optional contact and payment details" ["Information provided"]
  , entry "p261210-received-content" "Things you create or provide to us" "Collect content created, uploaded or received in services" []
  , entry "p261210-signed-out" "Information Google collects" "Associate signed-out data with browser, application or device identifiers" ["Not signed in"]
  , entry "p261210-device" "Your apps, browsers & devices" "Collect software, hardware, network identifiers and service interaction telemetry" []
  , entry "p261210-android" "Your apps, browsers & devices" "Receive periodic Android service connection and device reports" ["Android with Google apps"]
  , entry "p261210-activity" "Your activity" "Collect search, media, purchase, communication, partner-site and synchronized browsing activity" ["Relevant service and settings"]
  , entry "p261210-communications" "Your activity" "May collect call and message metadata" ["Use of communication services"]
  , entry "p261210-location" "Your location information" "Use location signals from devices, networks, activity and user labels" ["Product and settings"]
  , entry "p261210-external-sources" "Information Google collects" "May collect public-source and partner information" []
  , entry "p261210-age-estimation" "Information Google collects" "May obtain approximate age information from third parties for age-appropriate experiences" []
  , entry "p261210-collection-technology" "Information Google collects" "Use storage, tracking and logging technologies to collect and retain information" []
  , entry "p261210-service-purpose" "Why Google collects data" "Process information to deliver, maintain, improve and develop services" []
  , entry "p261210-anonymize-improvement" "Maintain & improve our services" "Anonymize data used for maintenance and improvement when feasible" []
  , entry "p261210-cross-service" "Provide personalized services" "Use user-enabled access to other Google services for personalization under accessing-service settings and policies" []
  , entry "p261210-sensitive-ads" "Provide personalized services" "Exclude sensitive categories from personalized ad targeting" []
  , entry "p261210-content-ads" "Provide personalized services" "Exclude Drive, Gmail and Photos content from personalized ads unless user enables access by a service supporting personalized ads" []
  , entry "p261210-advertiser-identification" "Provide personalized services" "Do not disclose identifying information to advertisers absent user request" []
  , entry "p261210-ad-measurement" "Measure performance" "Use interactions and related search activity for campaign measurement; partner-site activity may be linked" []
  , entry "p261210-new-purpose-consent" "Why Google collects data" "Request consent before processing for a purpose outside the policy" []
  , entry "p261210-activity-controls" "Your privacy controls" "Offer history and personalization controls across supported services" []
  , entry "p261210-export-delete" "Exporting & deleting your information" "Provide account content export and deletion mechanisms" []
  , entry "p261210-external-consent" "With your consent" "Share outside Google with consent; require explicit consent for sensitive information sharing" []
  , entry "p261210-managed-account" "With domain administrators" "Managed account administrators and resellers may access or restrict account information and controls" ["Organizational account"]
  , entry "p261210-processor" "For external processing" "Disclose to processors subject to instructions, confidentiality and security" []
  , entry "p261210-legal-disclosure" "For legal reasons" "Disclose when reasonably necessary on good-faith assessment for stated legal, enforcement, security or safety grounds" []
  , entry "p261210-partner-tracking" "When Google shares your information" "Permit certain partners to collect device or browser data for advertising and measurement" []
  , entry "p261210-transaction-notice" "When Google shares your information" "Preserve confidentiality and notify affected users before transfer or policy change in corporate transaction" []
  , entry "p261210-security" "Keeping your information secure" "Use encryption in transit, security controls and restricted access" []
  , entry "p261210-retention" "Retaining your information" "Retention differs by information category, purpose and settings; some longer retention for legal or business need" []
  , entry "p261210-deletion-delay" "Retaining your information" "Deletion process may delay removal from active and backup systems" []
  , entry "p261210-international" "Data transfers" "Apply policy protections to data processed abroad and comply with specified transfer frameworks" []
  , entry "p261210-ca-no-sale" "U.S. state law requirements" "Represent that personal information is not sold" []
  , entry "p261210-ca-no-sharing" "U.S. state law requirements" "Represent no sharing as defined by CCPA" []
  , entry "p261210-ca-sensitive" "U.S. state law requirements" "Use user-provided sensitive personal information only for CCPA-permitted purposes" []
  , entry "p261210-ca-rights" "U.S. state law requirements" "Recognize applicable state access, correction, deletion and nondiscrimination rights" []
  , entry "p261210-ca-anonymization" "U.S. state law requirements" "Maintain safeguards against reidentification of anonymized information" []
  , entry "p261210-state-requests" "U.S. state law requirements" "Validate account sign-in, accept authorized-agent contact and offer reconsideration by email response" []
  , entry "p261210-policy-scope" "When this policy applies" "Apply policy to Google and affiliate services except separate nonincorporating notices and external information practices" []
  , entry "p261210-policy-change" "Changes to this policy" "Do not reduce policy rights without explicit consent; provide prominent notice for significant changes" [] ]

example : corpus.length = 39 := by decide
end Lexguard.Google.Privacy20261210
