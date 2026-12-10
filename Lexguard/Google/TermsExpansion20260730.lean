import Lexguard.Google.Content20260730

namespace Lexguard.Google.TermsExpansion20260730

-- Initial selected clause expansion; historical source version unchanged.
def corpus : List ClauseEntry :=
  [ Content20260730.entry "tos-use-accept" "What's covered" [(.effect, "User", "Access or use signifies agreement, signed in or not", [], [])]
  , Content20260730.entry "tos-provider" "Service provider" [(.definition, "Google", "Google LLC is service provider and counterparty", [], [])]
  , Content20260730.entry "tos-age-permission" "Age requirements" [(.duty, "User", "Obtain parent or guardian authorization for account use", ["Below applicable account management age"], [])]
  , Content20260730.entry "tos-parent" "Age requirements" [(.effect, "Parent or guardian", "Terms apply and parent bears responsibility for child's service activity", ["Parent allows child's use"], [])]
  , Content20260730.entry "tos-age-extra" "Age requirements" [(.effect, "User", "Additional service age requirements may apply", [], [])]
  , Content20260730.entry "tos-affiliate-definition" "Your relationship with Google" [(.definition, "Google", "Google LLC and affiliates within defined usage", [], [])]
  , Content20260730.entry "tos-access-permission" "Your relationship with Google" [(.permission, "User", "Access and use services", ["Compliance with terms"], [])]
  , Content20260730.entry "tos-service-scope" "Provide a broad range of useful services" [(.definition, "Services", "Apps, platforms, integrations and devices", [], [])]
  , Content20260730.entry "tos-service-modification" "Develop, improve, and update Google services" [(.power, "Google", "Add or remove functionality, alter limits, introduce or discontinue services subject to the separate notice commitment", [], [])]
  , Content20260730.entry "tos-auto-updates" "Develop, improve, and update Google services" [(.representation, "Google", "Software may update automatically; controls vary by service", [], [])]
  , Content20260730.entry "tos-extra-terms" "Follow these terms and service-specific additional terms" [(.duty, "User", "Comply with general and applicable additional terms", [], [])]
  , Content20260730.entry "tos-privacy-application" "Follow these terms and service-specific additional terms" [(.effect, "User", "Privacy policy applies to service use", [], [])]
  , Content20260730.entry "tos-service-ip" "Follow these terms and service-specific additional terms" [(.effect, "Google", "Retain service intellectual property rights", [], [])]
  , Content20260730.entry "tos-law-compliance" "Respect others" [(.duty, "User", "Comply with applicable law", [], [])]
  , Content20260730.entry "tos-rights-respect" "Respect others" [(.duty, "User", "Respect others' rights", [], [])]
  , Content20260730.entry "tos-harm" "Respect others" [(.prohibition, "User", "Harm or abuse others or oneself, threaten or encourage such conduct", [], [])] ]

example : corpus.length = 16 := by decide

end Lexguard.Google.TermsExpansion20260730
