# Helvet Studio — Agent Instructions

This repository is the **single source of truth** for the **Helvet** studio brand, design system, and engineering philosophy.

When building or modifying any Helvet app (macOS, iOS/iPadOS, or Web):

1. **Read the core specs before writing UI or architecture:**
   - `docs/PHILOSOPHY.md` — non-negotiable product values
   - `docs/DESIGN.md` — monochrome chassis, typography, component grammar
   - `docs/ACCENTS.md` — per-app precision accent selection (strictly 1 accent per app)
   - `docs/ANTI_PATTERNS.md` — hard "never do this" guardrails
   - `docs/ENGINEERING.md` — local-first storage, keyboard ergonomics, release hygiene
   - `docs/VISUAL_QA.md` — `#if DEBUG` simulator seeding (`--helvet-qa-seed`), `helvet.*` accessibility IDs, `make qa` / `make qa-full` / `make sim-seed`
2. **Use `tokens/tokens.json` as the color/spacing authority.** Do not invent ad-hoc hex values or fall back to stock system blue.
3. **Bootstrap every new app with:**
   - `PRODUCT.md` (from `templates/PROJECT_PRODUCT.md`, `impeccable:product-schema 1`)
   - `DESIGN.md` (from `templates/PROJECT_DESIGN.md`, `impeccable:design-schema 1`)
   - Theme file adapted from `tokens/generated/HelvetTheme.swift` (Apple) or `tokens/generated/helvet-tokens.css` (Web)
   - Icon generator adapted from `templates/generate-icon.swift` (always macOS padded squircle + iOS full-bleed opaque 1024×1024 RGB)
4. **Update Helvet when you learn a reusable lesson.** If a visual fix, accessibility improvement, or platform rule applies to all future apps, update this repo and run `python3 tokens/build-tokens.py`.
