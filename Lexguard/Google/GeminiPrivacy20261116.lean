import Lexguard.Contract

namespace Lexguard.Google.GeminiPrivacy20261116

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"gemini-privacy", "2026-11-16-en", id, "https://support.google.com/gemini/answer/13594961?hl=en", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected paraphrases; not complete passage review or legal conclusions.
def corpus : List ClauseEntry :=
  [ entry "gem-scope" "Notice / Introduction" .effect "Google"
      "Supplement general privacy policy for signed-in Gemini use"
  , entry "gem-input" "What data is collected" .representation "Google"
      "Collect prompts, attachments, audio, feedback and instructions"
  , entry "gem-output" "What data is collected" .representation "Google"
      "Collect generated material and execution traces"
  , entry "gem-apps" "What data is collected" .representation "Google"
      "Collect connected-app, browser and device information"
  , entry "gem-remote" "What data is collected" .representation "Google"
      "Collect remote browser authentication cookies and remote computer data"
  , entry "gem-location" "What data is collected" .representation "Google"
      "Collect location and eligible subscription information"
  , entry "gem-use" "How your data is used" .representation "Google"
      "Process information for service provision, improvement, personalization and protection"
  , entry "gem-review" "How your data is used" .representation "Google"
      "Some collected data reviewed by humans including providers"
  , entry "gem-connected" "How Gemini Apps work with Connected Apps" .representation "Google"
      "Connected apps process information under applicable separate policies"
  , entry "gem-accidental" "Audio Features" .representation "Google"
      "Accidental activations processed like ordinary activations"
  , entry "gem-canvas" "Canvas" .representation "Google"
      "Public-link app data accessible to creators and other link holders"
  , entry "gem-history-control" "Configuring your settings" .representation "Google"
      "Provide history deletion, retention and AI-training controls"
  , entry "gem-anonymized" "Configuring your settings" .representation "Google"
      "History settings do not govern production of anonymized data"
  , entry "gem-settings-scope" "Configuring your settings" .representation "Google"
      "Changes do not alter other services' settings"
  , entry "gem-auto-delete" "How long we retain your data" .representation "Google"
      "Default eighteen-month history; alternative three, thirty-six or indefinite months"
  , entry "gem-reviewed" "How long we retain your data" .representation "Google"
      "Reviewed chats retained up to three years independently of history deletion"
  , entry "gem-account" "How long we retain your data" .representation "Google"
      "Some usage data retained until account deletion"
  , entry "gem-longer" "How long we retain your data" .representation "Google"
      "Longer retention for qualifying business or legal purposes"
  , entry "gem-off-retention" "How long we retain your data" .representation "Google"
      "Future history-disabled chats retained around two months"
  , entry "gem-separate-data" "How long we retain your data" .representation "Google"
      "History deletion does not remove remote execution, other service or carrier records"
  , entry "gem-export" "Requesting content removal and exporting your information" .representation "Google"
      "Provide removal request and export mechanisms"
  , entry "gem-task-risk" "Other things to know" .representation "Google"
      "Tasks may make erroneous purchases or disclosures"
  , entry "gem-custom-apps" "Other things to know" .representation "Google"
      "Custom third-party app data not monitored or secured by Google"
  , entry "gem-training-off" "Questions / How can I control whether Google uses my chat content" .representation "Google"
      "Future chats not used to train generative models when history off except feedback"
  , entry "gem-temp-training" "Questions / How long does Google retain my temporary chats" .representation "Google"
      "Temporary chats not used to train AI models"
  , entry "gem-feedback" "Questions / How does Google use my feedback" .representation "Google"
      "Feedback and associated data may be reviewed and retained up to three years"
  , entry "gem-audio-control" "Questions / How can I control whether Google uses my audio" .representation "Google"
      "Separate setting for audio and Live recordings with feedback exception"
  , entry "gem-notebook" "Questions / Notebooks" .representation "Google"
      "Notebook source files not directly used for generative model training"
  , entry "gem-avatar" "Questions / Avatars" .representation "Google"
      "Avatar recordings not used to train generative models except abuse or harm response"
  , entry "gem-avatar-delete" "Questions / Avatars" .representation "Google"
      "Delete unused avatar recordings after three years"
  , entry "gem-avatar-revoke" "Questions / Avatars" .representation "Google"
      "Revocation stops new avatar generation by recipient but does not delete prior output"
  , entry "gem-canvas-delete" "Questions / Canvas" .representation "Google"
      "Creator rather than interacting user controls deletion of submitted data" ]

example : corpus.length = 32 := by decide

end Lexguard.Google.GeminiPrivacy20261116
