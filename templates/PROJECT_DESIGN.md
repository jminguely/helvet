# <AppName> Design System

<!-- impeccable:design-schema 1 -->

## Visual World

**Helvet 2.0 Chassis + <Accent Name>** — pure white Light Mode (`#FFFFFF`) and deep obsidian Dark Mode (`#0B0B0C`), borderless warm-stone monochrome tonal surfaces (`#F5F4F1` / `#19191B`), `SF Pro Rounded` headings, single-row iOS headers, custom capsule switchers, generous whitespace, circular avatars/medallions, compact `20pt` rounded stat tiles, full-pill capsule CTAs, bold solid/filled SF Symbols, and tabular numerals — with **<Accent Name>** (`<Light Hex>` / `<Dark Hex>`) strictly reserved as a fine precision touch (app icon highlight, active rail indicator, active checkmarks, and a single primary CTA per view).

> Inherited from **Helvet 2.0** (`~/Dev/helvet/docs/DESIGN.md` & `tokens/tokens.json`).

## Mode & Platform

- **Mode:** Operate / Create / Reference *(pick one)*
- **Platforms:** macOS / iOS / Web *(specify versions)*
- **Appearance:** Adaptive Light and Dark Mode — both first-class.
- **UI Language:** Crisp English across controls and labels.

## Color Tokens

All monochrome chassis and semantic tokens inherit directly from `HelvetTheme` / `helvet-tokens.css` (`~/Dev/helvet/tokens/tokens.json`).

- **App Precision Accent:** `<accent-key>` (`<Accent Name>`)
  - Light: `<#HEX>`
  - Dark: `<#HEX>`
  - CTA Fill: `<#HEX>` (white text, ≥4.6:1 AA)
  - Hover: `<#HEX>` (Light) / `<#HEX>` (Dark)

## Typography & Iconography

- **Face:** System `SF Pro` (Apple) / `-apple-system, BlinkMacSystemFont, "Inter", sans-serif` (Web). No kickers/eyebrows above headings.
- **Numerals:** `.monospacedDigit()` / `font-variant-numeric: tabular-nums` on every number, quantity, date, duration, and ID.
- **Icons:** Solid filled SF Symbols (`.symbolVariant(.fill)`) for active states, stat tiles, and checkmarks; bold borderless minimal icons for toolbar/back actions.

## Signature Components

- **Whisper-Quiet Navigation Rail** (Desktop & Web): `rail` (`#F7F7F9` / `#121215`) + `1px` `hairline` boundary, borderless `Capsule()` `selection` pill + filled symbol + `6pt` `<Accent Name>` dot.
- **Airy Borderless List Rows**: Directly on `canvas` with circular thumbnail/medallion, bold title, quiet metadata, and minimal chevron.
- **Chunky Rounded Stat Tiles (`20pt` radius)**: Borderless `surface` tiles stacking a solid symbol above a bold tabular figure.
- **Capsule & Circular Button Grammar**: Primary (`Capsule()`, `accentFill`, max 1 per view), Secondary (`Capsule()`, borderless `surface`), Icon/Stepper (`Circle()`, borderless `surface`), Ghost (`Capsule()`, `inkSecondary`), with `@Environment(\.isEnabled)` dimming.
- **App Icon & Brand Mark**: Anodized obsidian casing, Swiss Ivory geometric glyph (`<describe glyph>`), single `<Accent Name>` detail.
