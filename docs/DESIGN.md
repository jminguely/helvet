# Helvet 2.0 Design System ("The Helvet Chassis")

## Visual World

**Swiss Editorial Air & Instrument Precision** — an adaptive monochrome chassis anchored on **pure white in Light Mode (`#FFFFFF`)** and **deep obsidian in Dark Mode (`#0B0B0C`)**. Hierarchy comes from generous open whitespace, borderless warm-stone tonal surfaces (`#F5F4F1` / `#19191B`), circular thumbnails/medallions, full-pill capsule CTAs, bold solid/filled SF Symbols, tabular numerals, and **one** signature precision accent color per app (strictly rationed).

---

## Core Architecture: Pure Borderless Canvas + 1 Precision Accent

- **95% of every screen is monochrome** (pure white/obsidian canvas, borderless tonal fills, 3-level ink hierarchy).
- **Zero card-outline clutter.** Do not box list rows or data sections inside hairline-bordered rectangles. Let content sit directly on `canvas` separated by generous spacing (`20–28pt`) or subtle inset hairlines, and reserve borderless `surface` blocks (`20pt` radius) for chunky stat tiles, step/content blocks, and grouped controls.
- **Zero system blue leakage.** Always override global `.tint` / accent to `inkPrimary` (`#161614` / `#F5F4F1`).
- **One precision accent per app** (chosen from `docs/ACCENTS.md`). Reserved strictly for:
  1. The single highlight detail in the app icon & brand mark.
  2. Active navigation rail indicator dot (`6pt`) and active status/verified checkmarks.
  3. At most **one** primary full-pill CTA button per workspace view.
  4. Critical alerts (or use `semantic.critical` when the app accent is not red).

---

## Surface & Ink Hierarchy (v2.0)

All exact values live in `tokens/tokens.json`.

| Role | Light | Dark | Usage |
| --- | --- | --- | --- |
| `canvas` | `#FFFFFF` | `#0B0B0C` | Primary workspace canvas (pure white / deep obsidian) |
| `rail` | `#FAF9F7` | `#111113` | Whisper-quiet warm stone desktop navigation rail / sidebar |
| `surface` | `#F5F4F1` | `#19191B` | Warm matte paper borderless tonal tiles, stat blocks, step cards, secondary capsules, search pills |
| `surfaceSubtle` | `#ECEAE5` | `#232326` | Pressed/hover states, secondary nested pills |
| `selection` | `#FFFFFF` | `#232326` | Active desktop navigation rail capsule |
| `listSelection` | `#F5F4F1` | `#1C1C1F` | Selected row fill inside master list panes |
| `hairline` | `#EEECE8` | `#242428` | Ultra-quiet `1px` structural pane boundaries & inset row dividers (never card outlines) |
| `inkPrimary` | `#161614` | `#F5F4F1` | Warm charcoal headings, body copy, figures, solid icons, monochrome links |
| `inkSecondary` | `#62615D` | `#9E9D98` | Secondary labels, metadata, captions |
| `inkTertiary` | `#75746F` | `#85847F` | Quiet dates, section labels, chevrons (≥4.6:1 AA on both `canvas` and `surface`) |

### Restrained Semantic Micro-Indicators

| Role | Light | Dark | Usage |
| --- | --- | --- | --- |
| `positive` | `#168A52` | `#34C77B` | `6pt` micro-indicator on Completed / Paid / Added |
| `warning` | `#9A5B00` | `#E5A024` | `6pt` micro-indicator on Adjusted / Substituted / Needs Review |
| `critical` | `#D63B22` | `#F2573D` | Destructive actions, Skipped / Overdue / Error states |
| `info` | `#52535E` | `#A1A2AE` | Monochrome slate for neutral-active states (never blue) |

---

## Typography & Iconography

- **Apple (macOS / iOS):** **SF Pro Rounded** (`.fontDesign(.rounded)`) for display headings, titles, buttons, stat tiles, and custom pill switchers — pairing Swiss geometric precision with tactile warmth (never sterile enterprise sans-serif). Standard `SF Pro` for long-form prose. **Never place an uppercase kicker/eyebrow above a heading** — let the heading speak on its own.
- **Zero Corporate Chrome & Single-Row iOS Headers:** Prefer custom soft capsule switchers (`HelvetPillSwitcher`) over stiff system `UISegmentedControl`, quiet typographic filter strips (bold text + tiny accent dot) over rows of heavy gray count-bubbles, hide empty categories in desktop sidebars, and on iOS root tab screens align the bold rounded screen title on the **same horizontal row** as minimal circular action buttons (`.toolbar(.hidden, for: .navigationBar)` on root tabs, `.toolbar(.visible, for: .navigationBar)` on pushed detail views) to eliminate the awkward 2-row large-title void.
- **Zero Control Redundancy & Proportional Stat Tiles:** Keep chunky stat tiles compact and square-ish (`maxWidth: 108–112pt`) centered on the editorial axis (never stretched into wide empty bars on desktop), and make the tiles themselves directly interactive rather than duplicating steppers/pickers underneath.
- **Web:** System sans stack (`-apple-system, BlinkMacSystemFont, "Inter", "Helvetica Neue", sans-serif`) + monospace stack (`ui-monospace, "SF Mono", Menlo, monospace`) for code/IDs.
- **Tabular Numerals (Mandatory):** Apply `.monospacedDigit()` (SwiftUI) or `font-variant-numeric: tabular-nums;` (CSS) to **every** monetary value, quantity, count, duration, timestamp, date, and ID.
- **Solid / Filled Iconography:** Use bold filled SF Symbols (`.symbolVariant(.fill)`) for active tabs, active rail items, stat tiles, checkmarks, and status badges; crisp `semibold` minimal icons for navigation/toolbar controls without heavy rectangular button boxes.

---

## Signature Component Grammar (Helvet 2.0)

1. **Whisper-Quiet Monochrome Navigation Rail** (macOS & Web):
   - Solid `224pt/px` `rail` column separated from the pure `canvas` workspace by a single `1px` `hairline` (prefer explicit `HStack` over translucent glass sidebars on macOS).
   - Active row uses a borderless `Capsule()` (`selection` fill) + filled SF Symbol + `6pt` precision accent indicator.
2. **Borderless Airy Rows & Circular Avatars / Medallions**:
   - List items sit directly on `canvas` with generous vertical breathing room (`12–16pt`), a circular thumbnail (`64–68pt` iOS / `46pt` macOS) or circular `surface` medallion with a solid filled symbol when no image exists, a tight 3-line hierarchy, and a minimal chevron.
3. **Chunky Monochrome Stat Tiles (`20pt` Radius)**:
   - Equal-width borderless `surface` tiles (`20pt` continuous corner radius) stacking a solid SF Symbol over a bold tabular value and quiet caption.
4. **Borderless Capsule & Circular Button Hierarchy**:
   - **Primary** (`Capsule()`, `accentFill` + white text, `50pt` iOS / `40pt` macOS): strictly **once** per view.
   - **Secondary** (`Capsule()`, borderless `surface` fill + `inkPrimary` text; `canvas` fill when placed inside a `surface` block).
   - **Icon / Stepper** (`Circle()`, borderless `surface` fill, `44×44pt` iOS / `32×32pt` macOS — zero horizontal padding bloat).
   - **Ghost** (`Capsule()`, transparent + `inkSecondary`, `surface` on press).
   - **Disabled States**: Every custom `ButtonStyle` MUST read `@Environment(\.isEnabled)` and dim opacity (`0.42–0.45`) when disabled.
5. **Micro-Indicator Pills**:
   - Borderless `Capsule()` (`surface` fill, or `canvas` fill when nested inside a `surface` block) + `6pt` soft-square semantic micro-indicator + `.lineLimit(1)` `.fixedSize(horizontal: true, vertical: false)`.
