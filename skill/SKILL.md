---
name: helvet
description: >-
  Apply the Helvet studio brand, design system (Swiss monochrome chassis + 1 precision accent),
  local-first values, iconography rules, and anti-patterns when creating or styling macOS, iOS,
  or Web apps. Activate whenever the user mentions "Helvet", "new Helvet app", "my studio brand",
  or asks to bootstrap a new app following their house style.
---

# Helvet Studio Skill

The canonical source of truth for **Helvet** lives at `/Users/jminguely/Dev/helvet`.

## When Activated

1. **Read the required studio references** from `/Users/jminguely/Dev/helvet`:
   - `docs/PHILOSOPHY.md` — 5 studio pillars (local-first, calm utility, native craft, Swiss/EU precision, pragmatic engineering)
   - `docs/DESIGN.md` — **Helvet 2.0** pure-white Light (`#FFFFFF`) & deep-obsidian Dark (`#0B0B0C`) borderless chassis, warm stone tonal tiles (`#F5F4F1` / `#19191B`, `20pt` radius), `SF Pro Rounded` display headings, single-row iOS headers, full-pill capsule CTAs, custom `HelvetPillSwitcher`, circular avatars/medallions, solid/filled SF Symbols, zero system blue
   - `docs/ACCENTS.md` — pre-verified AA-contrast per-app precision accents (strictly **1** accent per app)
   - `docs/ANTI_PATTERNS.md` — hard prohibitions (no system blue, no rainbow pills, no AI-slop gradients, no white-bordered iOS icons, no floating-point money)
   - `docs/VISUAL_QA.md` — Visual QA harness (`--helvet-qa-seed`, `helvet.*` accessibility IDs, `make qa` / `make qa-full` / `make sim-seed`, release QA gate)
   - `tokens/tokens.json` — exact color and geometry tokens

2. **When bootstrapping a new Helvet app**:
   - Confirm or pick **one** precision accent from `docs/ACCENTS.md` (and register the app in `docs/ACCENTS.md` & `README.md` if the user wants it tracked).
   - Create `PRODUCT.md` and `DESIGN.md` at the new repo root using `/Users/jminguely/Dev/helvet/templates/PROJECT_PRODUCT.md` and `PROJECT_DESIGN.md` (`impeccable` schema compatible).
   - Copy and adapt theme tokens:
     - **Apple (macOS / iOS)**: copy `/Users/jminguely/Dev/helvet/tokens/generated/HelvetTheme.swift` and set `HelvetTheme.appAccent = .<accent>`.
     - **Web**: copy `/Users/jminguely/Dev/helvet/tokens/generated/helvet-tokens.css` and `templates/web-starter.css`, setting `data-accent="<accent>"` on `<html>`.
   - For app icons, follow `/Users/jminguely/Dev/helvet/docs/ICONOGRAPHY.md` and adapt `templates/generate-icon.swift` (macOS padded squircle + iOS full-bleed opaque `1024×1024` RGB).
   - Set up the **Helvet Standard Command Grammar** (`Makefile` + `scripts/helvet.conf` + unified `scripts/` including `qa.sh`, `release-ios*.sh`, and `release-mac.sh` / `release-check.sh` / `update_appcast.py` from `/Users/jminguely/Dev/helvet/templates/`), following `docs/ENGINEERING.md` and `docs/VISUAL_QA.md`.
   - For Apple persistence & sharing, default to **local GRDB SQLite (App Group container) + Apple `CKSyncEngine` + optional zone-wide `CKShare`**, keeping portable packages (`.recetas`, `.licht`, `.chiffres`) as backup/export/import formats.

3. **When migrating an existing Helvet app to Helvet 2.0**:
   - Sync color & geometry tokens from `/Users/jminguely/Dev/helvet/tokens/generated/HelvetTheme.swift` (or `helvet-tokens.css`), preserving the app's registered accent.
   - Adopt the Helvet 2.0 checklist from `docs/DESIGN.md`: pure-white/obsidian canvas, warm stone borderless tiles (`20pt` radius), `SF Pro Rounded` headings, single-row iOS root headers (no 2-row large-title void), custom `HelvetPillSwitcher` instead of `UISegmentedControl`, circular avatars/medallions, compact interactive stat tiles (`maxWidth: 112pt`) with zero duplicate controls, and hide empty categories in desktop rails.
   - Install or update the Visual QA harness from `docs/VISUAL_QA.md` (`templates/scripts/qa.sh`, `--helvet-qa-seed`, `make qa` / `make qa-full`) and visually verify Light, Dark, and XXL captures before finishing.

4. **When updating Helvet itself**:
   - Edit `tokens/tokens.json` and run `python3 /Users/jminguely/Dev/helvet/tokens/build-tokens.py` to keep generated SwiftUI and CSS tokens synchronized.
