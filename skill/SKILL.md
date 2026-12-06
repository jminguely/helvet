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
   - `docs/DESIGN.md` — monochrome chassis (`alabaster` light `#F6F6F8`, `obsidian` dark `#0E0E10`, hairlines, 4-tier buttons, micro-dot pills, zero system blue)
   - `docs/ACCENTS.md` — pre-verified AA-contrast per-app precision accents (strictly **1** accent per app)
   - `docs/ANTI_PATTERNS.md` — hard prohibitions (no system blue, no rainbow pills, no AI-slop gradients, no white-bordered iOS icons, no floating-point money)
   - `tokens/tokens.json` — exact color and geometry tokens

2. **When bootstrapping a new Helvet app**:
   - Confirm or pick **one** precision accent from `docs/ACCENTS.md` (and register the app in `docs/ACCENTS.md` & `README.md` if the user wants it tracked).
   - Create `PRODUCT.md` and `DESIGN.md` at the new repo root using `/Users/jminguely/Dev/helvet/templates/PROJECT_PRODUCT.md` and `PROJECT_DESIGN.md` (`impeccable` schema compatible).
   - Copy and adapt theme tokens:
     - **Apple (macOS / iOS)**: copy `/Users/jminguely/Dev/helvet/tokens/generated/HelvetTheme.swift` and set `HelvetTheme.appAccent = .<accent>`.
     - **Web**: copy `/Users/jminguely/Dev/helvet/tokens/generated/helvet-tokens.css` and `templates/web-starter.css`, setting `data-accent="<accent>"` on `<html>`.
   - For app icons, follow `/Users/jminguely/Dev/helvet/docs/ICONOGRAPHY.md` and adapt `templates/generate-icon.swift` (macOS padded squircle + iOS full-bleed opaque `1024×1024` RGB).

3. **When updating Helvet itself**:
   - Edit `tokens/tokens.json` and run `python3 /Users/jminguely/Dev/helvet/tokens/build-tokens.py` to keep generated SwiftUI and CSS tokens synchronized.
