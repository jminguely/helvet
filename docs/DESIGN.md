# Helvet Design System ("The Helvet Chassis")

## Visual World

**Swiss Timetable & Instrument Precision** — an adaptive monochrome chassis anchored on cool alabaster in Light Mode (`#F6F6F8`) and deep obsidian graphite in Dark Mode (`#0E0E10`), structured by crisp `0.5–1pt` hairlines, tabular figures, custom quiet monochrome chrome, and **one** signature precision accent color per app (strictly rationed).

---

## Core Architecture: Shared Chassis + 1 Precision Accent

- **95% of every screen is monochrome** (alabaster/obsidian surfaces, hairline borders, 3-level ink hierarchy).
- **Zero system blue leakage.** Never rely on default macOS/iOS/browser blue focus rings, links, or sidebar highlights. Set global tint to `inkPrimary` (`#111114` / `#F4F4F6`).
- **One precision accent per app** (chosen from `docs/ACCENTS.md`). Reserved strictly for:
  1. The single highlight detail in the app icon & brand mark.
  2. Active navigation rail indicator dot (`5.5–6pt`).
  3. At most **one** primary CTA button per workspace view.
  4. Critical alerts (or use `semantic.critical` when the app accent is not red).

---

## Surface & Ink Hierarchy

All exact values live in `tokens/tokens.json`.

| Role | Light | Dark | Usage |
| --- | --- | --- | --- |
| `rail` | `#EFEFF2` | `#141417` | Left navigation rail / sidebar chrome |
| `canvas` | `#F6F6F8` | `#0E0E10` | Main workspace background behind cards |
| `surface` | `#FFFFFF` | `#19191D` | Elevated cards, sheets, list panes, secondary buttons |
| `surfaceSubtle` | `#ECECF0` | `#232329` | Quiet pills, hover fills, recessed inputs |
| `selection` | `#FFFFFF` | `#282830` | Active navigation rail pill (elevated monochrome) |
| `listSelection` | `#EAEAEF` | `#282830` | Selected row inside list panes |
| `hairline` | `#E2E2E7` | `#2A2A32` | `0.5–1pt` borders and dividers |
| `inkPrimary` | `#111114` | `#F4F4F6` | Headings, body copy, figures, monochrome links |
| `inkSecondary` | `#5F606B` | `#9A9BA6` | Secondary labels, metadata, captions |
| `inkTertiary` | `#6C6D79` | `#868794` | Quiet dates, section headers, subtle icons (≥4.6:1 AA) |

### Restrained Semantic Micro-Indicators

| Role | Light | Dark | Usage |
| --- | --- | --- | --- |
| `positive` | `#168A52` | `#34C77B` | 5.5pt status dot on Completed / Paid / Positive deltas |
| `warning` | `#9A5B00` | `#E5A024` | 5.5pt status dot on Pending / Needs Review |
| `critical` | `#D63B22` | `#F2573D` | Destructive actions, Overdue / Error states |
| `info` | `#52535E` | `#A1A2AE` | Monochrome slate for neutral-active states (never blue) |

---

## Typography

- **Apple (macOS / iOS):** System San Francisco (`SF Pro`) with disciplined weight hierarchy (`.semibold` / `.bold` for titles & totals, `.regular` / `.medium` for rows & fields).
- **Web:** System sans stack (`-apple-system, BlinkMacSystemFont, "Inter", "Helvetica Neue", sans-serif`) or `Inter` + monospace stack (`ui-monospace, "SF Mono", Menlo, monospace`) for code/IDs.
- **Tabular Numerals (Mandatory):** Apply `.monospacedDigit()` (SwiftUI) or `font-variant-numeric: tabular-nums;` (CSS) to **every** monetary value, count, duration, timestamp, date, and ID.

---

## Signature Component Grammar

1. **Custom Monochrome Navigation Rail** (Desktop & Web):
   - `220–232pt/px` width on `rail` background separated by a `1px` `hairline`.
   - Top brand header with monochrome/obsidian geometric mark + app name.
   - Active item uses `selection` fill + `5.5–6pt` precision accent dot.
2. **Cards & Group Boxes**:
   - `surface` background + `1px` `hairline` border + continuous `12px` radius.
   - Light mode only: ultra-subtle ambient shadow (`0 2px 8px rgba(0,0,0,0.035)`). Dark mode: no drop shadow, rely on luminance + hairline.
3. **Explicit 4-Tier Button Hierarchy**:
   - **Primary** (`accentFill` + white text, hover `accentHover`): strictly **once** per view.
   - **Secondary** (`surface` + `hairline` border + `inkPrimary`, hover `surfaceSubtle`): default action button.
   - **Ghost** (transparent + `inkSecondary`, hover `surfaceSubtle`): icon & toolbar actions.
   - **Link** (`inkPrimary` text, accent color on hover): replaces stock blue links.
4. **Micro-Dot Status Pills**:
   - Uniform `surfaceSubtle` fill + `hairline` border + `5.5pt` colored semantic dot + `inkPrimary` text.
   - Only `critical` states may tint the pill surface lightly (`critical` at ~10% opacity).
