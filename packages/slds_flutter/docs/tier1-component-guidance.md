# Tier 1 Component Guidance

All Tier 1 components must use `SldsTokenSet` values for color, spacing, radius, typography, motion, and elevation.

## Sample Strings

| Locale | Button | Input label | Checkbox |
| --- | --- | --- | --- |
| English | Renew revenue licence | Email address | I confirm the information is correct |
| Sinhala | වාහන ආදායම් බලපත්‍රය අලුත් කරන්න | විද්‍යුත් තැපෑල | මම තොරතුරු නිවැරදි බව තහවුරු කරමි |
| Tamil | வாகன வரி உரிமத்தை புதுப்பிக்கவும் | மின்னஞ்சல் | தகவல் சரியானது என்பதை நான் உறுதிப்படுத்துகிறேன் |

## Handoff Evidence

- Automated accessibility: passing in `flutter test` for Button, Input, and Checkbox across English, Sinhala, and Tamil.
- Manual TalkBack: pending device run.
- Manual VoiceOver: pending device run.
- Visual regression: Tier 1 light-mode golden baseline generated and checked in `flutter test`.
- Low-end Android 8 evidence: pending device lab.

## Figma Parity Notes

- The Card source node includes Inter styles while the Alpha typography variables specify Google Sans. The Flutter implementation resolves through SLDS typography tokens; final font packaging remains a handoff confirmation item.
