# Design system — xFRAME mobile

This document captures the design-language decisions for xframe-mobile. The source of truth for visual constants is `lib/ui/tokens.dart`; this doc explains the *why*.

## North star

Make this app indistinguishable from a first-party Apple app for financial domain users (Wallet, Stocks, Mail are the references). The user works with money and approvals; they need to feel that taps land, that data is precise, and that the system respects their attention.

## Choices, and why

### Cupertino-first, not Material

The default Flutter path is `MaterialApp`. For iOS-first products in a finance domain, going truly Cupertino is worth the extra work — it removes the uncanny-valley feel users get from Material-on-iOS.

- Root: `CupertinoApp`.
- Widgets: prefer `CupertinoButton`, `CupertinoTextField`, `CupertinoListTile`, `CupertinoNavigationBar`, `CupertinoSliverNavigationBar`, `CupertinoPageScaffold`, `showCupertinoModalPopup`, `CupertinoActionSheet`.
- When Cupertino lacks a widget (e.g., no good progress-bar primitive), wrap a Material widget in Cupertino-styled theming. Stay sparing.

### SF Pro on iOS, system semantic colors

No custom font family. `CupertinoApp` resolves text to SF Pro on iOS automatically. Android falls back to Roboto; that's fine for v1.

Colors use `CupertinoDynamicColor` so light/dark adaptation is free: `systemBackground`, `secondarySystemBackground`, `label`, `secondaryLabel`, `separator`, `systemBlue`, `systemGreen`, `systemRed`, `systemOrange`, `systemYellow`.

### Typography — Apple HIG scale

`tokens.dart` defines `largeTitle`, `title1/2/3`, `headline`, `body`, `callout`, `subhead`, `footnote`, `caption1/2`, and `monoBody`. Sizes and letter-spacing match Apple HIG.

**`monoBody` is required for money.** It uses SF Mono on iOS so digits align in columns — non-negotiable for pricing screens.

### 4pt spacing grid

`space1` (4), `space2` (8), `space3` (12), `space4` (16), `space5` (20), `space6` (24), `space8` (32), `space10` (40), `space12` (48). Anything else is a custom value and needs justification in the PR.

### Radii

`radiusSm` (8) for inputs, `radiusMd` (12) for buttons, `radiusLg` (16) for cards, `radiusXl` (24) for sheet handles. Match the visual weight of Apple's stock controls.

### Financial semantic colors

`revenuePositive` / `revenueNegative` / `warning` and `approvalPending` / `approvalApproved` / `approvalRejected`. **Use the semantic name in code, not the underlying system color** — if a designer changes the mapping later, code keeps working.

### Haptics

Every meaningful tap gets a haptic:
- `selectionClick` — list rows, buttons, segment changes.
- `mediumImpact` — confirm a write (tool approval).
- `heavyImpact` — hard-block (FX spread below minimum), errors.

Haptics are cheap to add and the app feels lifeless without them.

### Motion

Default to `CupertinoPageRoute`. Custom animations < 300ms, `Curves.easeInOut`. No bouncy springs in financial workflows.

### Dark mode

First-class from day one. Every screen tested in both modes. `CupertinoDynamicColor.resolve(context, color)` is the canonical way to pick the right shade — never hard-code hex except in tokens.

## Component inventory

| Component        | Source                              | Purpose                                            |
|------------------|-------------------------------------|----------------------------------------------------|
| `XfButton`       | `ui/components/xf_button.dart`      | Primary / secondary / destructive with haptics.    |
| `XfTextField`    | `ui/components/xf_text_field.dart`  | Labelled Cupertino input with error state.         |
| `XfCard`         | `ui/components/xf_card.dart`        | Surface container for grouped content.             |
| `XfListTile`     | `ui/components/xf_list_tile.dart`   | Tappable list row with 44pt minimum tap target.    |
| `XfLoadingIndicator` | `ui/components/xf_states.dart`  | Centred spinner with optional label.               |
| `XfEmptyState`   | `ui/components/xf_states.dart`      | Icon + title + description.                        |
| `XfErrorView`    | `ui/components/xf_states.dart`      | Error message with optional retry.                 |

## Accessibility

- Tap targets ≥ 44×44 points.
- All text uses semantic styles from `XfTokens` so Dynamic Type scaling works.
- Color is never the sole carrier of state — pair with icon or text.
- Test with VoiceOver before any phase ships.

## Figma

A Figma file for the design system will be created in parallel with the build and linked here. For Phase 1, the source of truth is `lib/ui/tokens.dart` + this document.

Figma file URL: `<to be added>`
