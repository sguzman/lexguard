import Lexguard.Contract

namespace Lexguard.Google.Privacy20261130

def entry (id locator : String) (specs : List (NormKind × String × List String)) : ClauseEntry :=
  let ref : ClauseRef := { documentId := "google-us-privacy", versionId := "2026-11-30-us", clauseId := id, sourceUrl := "https://policies.google.com/privacy?hl=en-US", locator := locator }
  { source := ref, status := .unresolved, norms := specs.map fun (kind, action, conditions) =>
    { source := ref, kind := kind, actor := "Google", action := action, conditions := conditions } }

-- Provisional notice paraphrases, not grants of statutory permission.
def corpus : List ClauseEntry :=
  [ entry "privacy-user-input" "Information Google collects / Things you create or provide" [
      (.representation, "Collect account information and content supplied or created by user", ["Depends on services and account use"])]
  , entry "privacy-device-data" "Information Google collects / Your apps, browsers & devices" [
      (.representation, "Collect device, browser, application identifiers and technical interactions", ["Depends on service use"])]
  , entry "privacy-activity" "Information Google collects / Your activity" [
      (.representation, "Collect searches, viewed content, interactions and other activity", ["Depends on service use and settings"])]
  , entry "privacy-location" "Information Google collects / Your location information" [
      (.representation, "Determine location using device signals, IP address and other sources", ["Depends on device and account settings"])]
  , entry "privacy-service-purpose" "Why Google collects data" [
      (.representation, "Use information to provide, maintain, improve and develop services", []),
      (.representation, "Measure performance, communicate and protect users and Google", []),
      (.representation, "Personalize services, content and advertising", ["Subject to applicable controls"])]
  , entry "privacy-advertising" "Why Google collects data / Provide personalized services" [
      (.representation, "Do not personalize ads based on sensitive categories", []),
      (.representation, "Do not disclose personally identifying information to advertisers unless the user requests it", []),
      (.representation, "Do not personalize ads using Drive, Gmail or Photos content unless user enables access by another service supporting personalized advertising", []),
      (.representation, "Personalize content and ads using cross-service data when the user enables access, subject to the accessing service policies and settings", [])]
  , entry "privacy-consent-sharing" "Sharing your information / With your consent" [
      (.representation, "Share personal information outside Google with consent", ["Consent"])]
  , entry "privacy-domain-admin" "Sharing your information / With domain administrators" [
      (.representation, "Domain administrators may access and manage organizational accounts", ["Managed account"])]
  , entry "privacy-processing" "Sharing your information / For external processing" [
      (.representation, "Provide information to affiliates or trusted processors under instructions and confidentiality safeguards", [])]
  , entry "privacy-legal-sharing" "Sharing your information / For legal reasons" [
      (.representation, "Disclose information in specified legal, enforcement, fraud, security and safety circumstances", ["Good-faith belief disclosure necessary"])]
  , entry "privacy-controls" "Your privacy controls" [
      (.representation, "Provide account activity, advertising and other privacy controls", ["Availability depends on service and account"]),
      (.representation, "Provide tools to review and update information", [])]
  , entry "privacy-export-delete" "Exporting & deleting your information" [
      (.representation, "Provide tools to export information or request removal and deletion", []),
      (.representation, "Allow deletion of selected content, activity, services or account", ["Relevant controls available"])]
  , entry "privacy-retention" "Retaining your information" [
      (.representation, "Retention varies by data type, user settings and purpose", []),
      (.representation, "Retain some information for legitimate business or legal purposes", ["Applicable retention reason"])]
  , entry "privacy-security" "Keeping your information secure" [
      (.representation, "Use security measures to protect information", [])]
  , entry "privacy-policy-change" "About this policy / Changes to this policy" [
      (.representation, "Do not reduce privacy-policy rights without explicit consent", []),
      (.representation, "Provide more prominent notice of significant policy changes", ["Significant change"])] ]

end Lexguard.Google.Privacy20261130
