# Content Rating + Data Safety (Actionable Submission Answers)

## IARC Content Rating (recommended answers for current build)
- Violence: **None**
- Blood/Gore: **None**
- Sexual content or nudity: **None**
- Profanity: **None / Mild (if final prompt wording changes)**
- Drugs/Alcohol/Tobacco: **None**
- Gambling: **None**
- User-generated content: **No**
- Location sharing: **No**

Expected rating: **Everyone** or **Teen** (depends on final wording).

## Data Safety form (Google Play)
For this release candidate:
- Does app collect data? **No**
- Does app share data? **No**
- Is all data encrypted in transit? **Not applicable (no network data collection)**
- Can users request data deletion? **Not applicable (no account/server data)**

## Device/storage behavior disclosure
- Local storage only:
  - Best score
  - Sound enabled toggle
  - Haptics enabled toggle
- Storage mechanism: `SharedPreferences` (on-device)

## Permissions
- Dangerous permissions required: **None**
- Internet required: **No** (offline gameplay)

## Recheck triggers before each release
Re-open Data Safety if you add:
- Analytics SDK
- Ads SDK
- Crash reporting with identifiers
- Account/login
- Cloud save / backend APIs
