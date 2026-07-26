# SLDS_Alpha V0.1 — Flutter review manifest

This review is Figma-first. Each linked reference is a frozen capture from
`SLDS_Alpha V0.1` (`FicNTPKmH6HF7KZaZYRDKG`); Flutter goldens protect the
approved result after design review and do not replace Figma approval.

| Component | Figma source | Flutter evidence | Review status |
| --- | --- | --- | --- |
| Button | `213:1969` | Widgetbook contract + 96-state golden | Approved 2026-07-26 |
| Icon Button | `217:9203` | Widgetbook contract + 96-state golden | Approved 2026-07-26 |
| Text Input | `391:2787` | Widgetbook matrix + locale, state and golden tests | Approved 2026-07-26 |
| Text Area | `515:991` | Widgetbook matrix + character-count golden tests | Approved 2026-07-26 |
| Form Fieldset | `1097:5141` | responsive group implementation + golden | Approved 2026-07-26 |
| Accordion | `533:3035` | Widgetbook contract; `accordion.png`; collapsed/expanded, keyboard, semantics, locale and responsive tests | Pending consolidated Flutter review |
| Avatar | `502:3768` | Widgetbook contract; `avatar_matrix.png`; all size/type combinations, image semantics and locale tests | Pending consolidated Flutter review |
| Tooltip | `502:4336` | Widgetbook contract; `tooltip_matrix.png`; all Figma variants plus overlay, hover/focus/tap/keyboard trigger tests | Pending consolidated Flutter review |
| Checkbox | `542:442` | `checkbox_matrix.png`, all Figma property combinations, keyboard semantics | Approved 2026-07-26 |
| Radio | `541:307` | `radio_matrix.png`, all Figma property combinations, keyboard semantics | Approved 2026-07-26 |
| Toggle | `543:6036` | `toggle_matrix.png`, all six Figma states, keyboard semantics | Approved 2026-07-26 |
| Badge | `459:1448` | `badge_matrix.png`, all 13 Figma types | Approved 2026-07-26 |
| Dialog | `533:3910` | Widgetbook contract; `dialog.png`; action-slot localization test | Approved 2026-07-26 |
| Header | `346:3816` | Widgetbook state matrix; `header_matrix.png`; default/progress and keyboard test | Approved 2026-07-26 |
| Dropdown | `543:6439` | Widgetbook contract; `dropdown_matrix.png`; Figma visual states, overlay search, locale and accessibility tests | Approved 2026-07-26 |

## Review rules

- Use the frozen PNG and metadata in each `design/figma/<component>/` folder
  as the design comparison baseline.
- Review individual component geometry at Figma dimensions. Catalog pages may
  stack examples responsively; that does not change the component contract.
- Light mode is the captured source. Dark and high-contrast token modes remain
  functional catalog modes but lack source-specific Figma approval captures.
- English, Sinhala, and Tamil content is supplied by component parameters;
  no component has a baked-in end-user action label.

## Dropdown decision record

Figma's `Default`, `Filling`, and `Variant3` states are captured as
`defaultState`, `filling`, and `selectedOpen`. The two open states are
catalog/golden visual references. Real interaction is deliberately stronger
than the static component set: it opens in an overlay (so scrollable parents
cannot clip it) and filters its caller-supplied, localized options.
