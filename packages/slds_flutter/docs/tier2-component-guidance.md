# Tier 2 Component Guidance

All Tier 2 components must use `SldsTokenSet` values for color, spacing, radius, typography, motion, and elevation.

## Figma Source Nodes

| Component | Figma source |
| --- | --- |
| Tab | `346:487` Tab strip |
| Accordion | `533:3035` Accordion |
| List | `533:1975` List Item |
| Progress | `346:4321` Progress Bar |
| Stepper | `502:2651` Step Indicator |
| Avatar | `502:3768` Avatar |
| Chip | `512:1015` Chips |
| Tooltip | `502:4336` Tooltip |
| Tag | Mapped from Chip and Badge primitives; dedicated Tag source node not available |
| Pagination | Mapped from Button and Navigation primitives; dedicated Pagination source node not available |
| Navigation Drawer | Mapped from Navigation and List primitives; dedicated Drawer source node not available |

## Sample Strings

| Locale | Tab | Accordion | List | Chip | Tooltip | Drawer |
| --- | --- | --- | --- | --- | --- | --- |
| English | Overview | Required documents | Revenue licence | Verified | Help information | Service menu |
| Sinhala | සාරාංශය | අවශ්‍ය ලේඛන | ආදායම් බලපත්‍රය | තහවුරු කළ | උදව් තොරතුරු | සේවා මෙනුව |
| Tamil | சுருக்கம் | தேவையான ஆவணங்கள் | வரி உரிமம் | சரிபார்க்கப்பட்டது | உதவி தகவல் | சேவை பட்டி |

## Handoff Evidence

- Automated state coverage: scaffolded in `test/tier2_state_test.dart`.
- Visual regression: scaffolded in `test/tier2_visual_regression_test.dart`.
- Manual TalkBack: pending device run.
- Manual VoiceOver: pending device run.
- Low-end Android 8 evidence: pending device lab.
