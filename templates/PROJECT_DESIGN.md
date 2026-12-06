# <AppName> Design System

<!-- impeccable:design-schema 1 -->

## Visual World

**Helvet Chassis + <Accent Name>** — adaptive Swiss monochrome precision (cool alabaster Light Mode `#F6F6F8`, deep obsidian Dark Mode `#0E0E10`, `0.5–1pt` hairlines, tabular numerals, custom quiet monochrome chrome) with **<Accent Name>** (`<Light Hex>` / `<Dark Hex>`) strictly reserved as a fine precision touch (app icon highlight, active rail dot, single primary CTA per view).

> Inherited from **Helvet** (`~/Dev/helvet/docs/DESIGN.md` & `tokens/tokens.json`).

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

## Typography

- **Face:** System `SF Pro` (Apple) / `-apple-system, BlinkMacSystemFont, "Inter", sans-serif` (Web).
- **Numerals:** `.monospacedDigit()` / `font-variant-numeric: tabular-nums` on every number, date, duration, and ID.

## Signature Components

- **Monochrome Navigation Rail / Sidebar**: `rail` background, `selection` active pill + `6pt` `<Accent Name>` dot, zero system blue.
- **4-Tier Button Grammar**: Primary (`accentFill`, max 1 per view), Secondary (`surface` + `hairline`), Ghost (`inkSecondary`), Link (`inkPrimary` → accent on hover).
- **Micro-Dot Status Pills**: `surfaceSubtle` + `hairline` + `5.5pt` semantic dot (`positive`, `warning`, `critical`, `info`).
- **App Icon & Brand Mark**: Anodized obsidian casing, Swiss Ivory geometric glyph (`<describe glyph>`), single `<Accent Name>` detail.
