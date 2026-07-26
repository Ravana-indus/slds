# Icon Button — Flutter visual review

**Status:** Approved 2026-07-26  
**Figma source:** [Icon Button component set](https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=217-9203) (`217:9203`)  
**Reference:** `icon-button-component-set.png`, 358 × 1788 px, SHA-256 `3213afa0cbf2df5e3b803d170f326855cabdab31430384026063a486cef7dcf8`

## Side-by-side review

| Frozen Figma reference | Flutter fixed-dimension golden |
| --- | --- |
| ![Figma Icon Button reference](icon-button-component-set.png) | ![Flutter Icon Button matrix](../../../packages/slds_flutter/test/goldens/icon_button_matrix.png) |

## Review scope

- 96 approved combinations: Primary, Secondary, Ghost and Destructive × Small, Medium, Large and Extra Large × Default, Hover, Focus, Pressed, Disabled and Loading.
- 358 × 1788 px reference layout; the Flutter golden uses the same fixed grid geometry.
- Primary/secondary/ghost focus ring is gold; destructive focus ring is red, matching the Figma component set.
- Icon-only controls expose a required accessible label and actual pointer, Tab, Space and Enter behavior.

The matching Next.js/Storybook Icon Button is approved to proceed from this
Flutter reference.
