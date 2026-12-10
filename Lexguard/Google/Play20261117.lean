import Lexguard.Contract

namespace Lexguard.Google.Play20261117

def entry (id locator : String) (k : NormKind) (actor action : String)
    (cond exc : List String := []) : ClauseEntry :=
  let ref : ClauseRef := ⟨"google-play-us", "2026-11-17-us", id,
    "https://play.google.com/intl/en-us/about/play-terms/index.html", none, locator⟩
  let norm : ContractNorm :=
    { source := ref, kind := k, actor := actor, action := action,
      conditions := cond, exceptions := exc }
  { source := ref, status := .unresolved, norms := [norm] }

def corpus : List ClauseEntry :=
  [ entry "play-priority" "1 / Applicable Terms" .effect "Google and user"
      "Play terms prevail over conflicting general terms"
  , entry "play-amendment" "2 / Changes to these Terms" .duty "Google"
      "Allow at least 30 days before changed terms take effect"
  , entry "play-decline" "2 / Changes to these Terms" .duty "Google"
      "Offer download and exit with prior terms governing use of downloaded copy" ["User rejects amendments"]
  , entry "play-seller" "3 / Purchase of Content" .effect "Google or provider"
      "Separate transaction agreement with identified seller"
  , entry "play-final-sales" "3 / All Sales Final" .effect "Seller"
      "Generally deny refunds" [] ["General terms or applicable refund policies"]
  , entry "play-renewal" "3 / Subscriptions" .effect "Google"
      "Renew and charge periodically"
  , entry "play-price" "3 / Subscriptions / Price Increases" .duty "Google"
      "Delay higher charge until requisite notice period" ["Price increase"]
  , entry "play-license" "4 / License to Use Content" .permission "User"
      "Limited nonexclusive personal use of acquired content"
  , entry "play-termination" "4 / Violation of License Terms" .power "Google"
      "Terminate access without refund for terms breach" ["Terms breach"]
  , entry "play-removal" "4 / Removal or Unavailability of Content" .power "Google"
      "Withdraw acquired content in specified circumstances"
  , entry "play-remedy" "4 / Removal or Unavailability of Content" .effect "Google"
      "Claim refund as exclusive remedy if issued" ["Google issues refund"]
  , entry "play-access" "2 / Access to and Use of Content" .effect "User"
      "Access depends on compatible equipment and software"
  , entry "play-region" "2 / Access to and Use of Content" .effect "Google"
      "Availability varies geographically"
  , entry "play-age" "2 / Age Restrictions" .duty "Minor"
      "Obtain parental or guardian permission"
  , entry "play-data-fees" "2 / Third-Party Fees" .duty "User"
      "Bear third-party access charges"
  , entry "play-update" "2 / Updates" .effect "User"
      "Accept automated updates"
  , entry "play-critical-update" "2 / Updates" .power "Google"
      "Override update settings for critical security or operability or abuse prevention"
  , entry "play-system-data" "2 / System Services" .representation "Google"
      "System components may use background network traffic"
  , entry "play-provider-data" "2 / Information about You" .representation "Google"
      "Disclose transaction information to content providers for fulfillment"
  , entry "play-family-data" "2 / Information about You" .representation "Google"
      "Expose specified account and purchase details to family group members"
  , entry "play-security" "2 / Unauthorized Access to Accounts" .duty "User"
      "Protect account credentials and refrain from sharing them"
  , entry "play-harvest" "2 / Unauthorized Access to Accounts" .prohibition "User"
      "Harvest personal data of other users through Play"
  , entry "play-disabled" "2 / Disabled Accounts" .effect "User"
      "May lose stored content and family features following account disablement"
  , entry "play-malware" "2 / Malware protection" .power "Google"
      "Analyze security signals and block harmful apps"
  , entry "play-malware-controls" "2 / Malware protection" .representation "Google"
      "Some protections can be disabled while specified analysis continues"
  , entry "play-instant" "2 / Android Instant Apps" .representation "Google"
      "Temporarily download app code and synchronize settings"
  , entry "play-instant-off" "2 / Android Instant Apps" .right "User"
      "Disable instant apps in device settings"
  , entry "play-confirmation" "3 / Purchase of Content" .effect "User"
      "Purchase contract completes upon confirmation email"
  , entry "play-preorder" "3 / Pre-orders" .right "User"
      "Cancel preorder before availability"
  , entry "play-preorder-cancel" "3 / Pre-orders" .power "Google"
      "Cancel preorder if price changes; cancel when withdrawn"
  , entry "play-family-payment" "3 / Family Payment Method" .duty "Family manager"
      "Bear charges made through family payment method"
  , entry "play-payment" "3 / Google Payments" .duty "User"
      "Accept payment terms and pay amounts owed"
  , entry "play-payment-method" "3 / Other Payment Processing Methods" .power "Google"
      "Add or remove payment mechanisms"
  , entry "play-carrier" "3 / Eligibility for Carrier Billing" .representation "Google"
      "Transmit device identifiers to carrier for billing eligibility"
  , entry "play-pricing" "3 / Pricing" .effect "Seller"
      "Change price or availability before purchase"
  , entry "play-tax" "3 / Taxes" .duty "User"
      "Bear applicable transaction taxes"
  , entry "play-refund-reversal" "3 / All Sales Final" .effect "User"
      "May lose access after transaction reversal"
  , entry "play-early-charge" "3 / Subscriptions" .permission "Google"
      "Charge up to 48 hours before billing period"
  , entry "play-trial" "3 / Subscriptions / Trial Periods" .effect "User"
      "Trial converts to charged subscription unless canceled"
  , entry "play-cancel" "3 / Subscriptions / Cancellations" .right "User"
      "Cancel before period ends for next period"
  , entry "play-current-refund" "3 / Subscriptions / Cancellations" .effect "User"
      "No current-period refund except refund policy"
  , entry "play-print" "3 / Subscriptions / Reductions for Print Subscribers" .effect "User"
      "Reduced rate ends if qualifying print subscription lapses"
  , entry "play-price-consent" "3 / Subscriptions / Price Increases" .power "Google"
      "Cancel subscription if required price consent not obtained"
  , entry "play-retry" "3 / Subscriptions / Payment Issues" .permission "Google"
      "Retry collection on original or backup method"
  , entry "play-payment-cancel" "3 / Subscriptions / Payment Issues" .power "Google"
      "Cancel subscription after failed collection"
  , entry "play-eula" "4 / License to Use Content" .effect "User"
      "Additional provider EULA may govern apps and games"
  , entry "play-beneficiary" "4 / Third-Party Provisions" .effect "Licensor"
      "Third-party beneficiary status limited to directly relevant provisions"
  , entry "play-defect" "4 / Defective Content" .other "User"
      "Recommendation to inspect and report defects promptly"
  , entry "play-removal-notice" "4 / Removal or Unavailability of Content" .permission "Google"
      "May notify of removal when possible for Google-sold content"
  , entry "play-replacement" "4 / Removal or Unavailability of Content" .permission "Google"
      "May offer replacement or partial or full refund if copy cannot be downloaded"
  , entry "play-transfer" "4 / Multiple Accounts" .permission "User"
      "Transfer content between own accounts where enabled"
  , entry "play-device-limit" "4 / Limits on access on Devices" .power "Google"
      "Restrict number of devices or software applications"
  , entry "play-dangerous" "4 / Dangerous Activities" .representation "Google"
      "Services not intended for specified safety-critical activities"
  , entry "play-tv-rules" "4 / Google Play Movies & TV/Google TV" .effect "User"
      "Additional usage rules apply" ]

theorem minimumNotice (days : Nat) (h : days ≥ 30) : decide (days ≥ 30) = true := by
  simp [h]

example : corpus.length = 54 := by decide

end Lexguard.Google.Play20261117
