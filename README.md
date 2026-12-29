# Helvet

**Helvet** is a personal software studio and design system for building calm, local-first, Swiss-precision applications across **macOS**, **iOS/iPadOS**, and the **Web**.

Every Helvet app shares the same monochrome architectural chassis, data-ownership values, and engineering discipline — differentiated by **one** signature precision accent color per app.

---

## Repository Map

| Path | Purpose |
| --- | --- |
| `AGENTS.md` | Entry point and rules for AI coding agents (Antigravity, Claude Code, Cursor, Codex). |
| `docs/PHILOSOPHY.md` | The 5 studio pillars (local-first, calm utility, native craft, Swiss/EU precision, pragmatic engineering). |
| `docs/DESIGN.md` | The **Helvet Chassis** visual language: surfaces, typography, hairlines, component grammar, and Light/Dark rules. |
| `docs/ACCENTS.md` | Pre-verified AA-contrast per-app precision accents (Light, Dark, CTA fill, hover). |
| `docs/ICONOGRAPHY.md` | App icon grammar (obsidian casing, Swiss ivory glyph, 1 accent detail) + macOS vs. iOS/Web export rules. |
| `docs/ANTI_PATTERNS.md` | Hard prohibitions to prevent generic SaaS / AI-slop drift. |
| `docs/ENGINEERING.md` | Local-first storage patterns, keyboard-first ergonomics, and release conventions. |
| `docs/VISUAL_QA.md` | Zero-dependency Visual QA, Simulator seeding (`--helvet-qa-seed`), `helvet.*` accessibility IDs, and HTML contact sheet standard. |
| `tokens/tokens.json` | Single source of truth for all chassis colors, semantic dots, spacing, radii, and accent pairs. |
| `tokens/build-tokens.py` | Regenerates `tokens/generated/HelvetTheme.swift` and `tokens/generated/helvet-tokens.css`. |
| `templates/` | Copy-ready `PROJECT_DESIGN.md`, `PROJECT_PRODUCT.md`, `Makefile.template`, `scripts/` (unified Visual QA, iOS TestFlight, macOS Sparkle/DMG release helpers), `generate-icon.swift`, and `web-starter.css`. |
| `skill/SKILL.md` | Global Antigravity / cross-agent skill (symlinked to `~/.agents/skills/helvet`). |

---

## Starting a New Helvet App

1. Create a new repository (e.g. `~/Dev/my-app`).
2. Pick **one** precision accent from `docs/ACCENTS.md` (not yet claimed, or intentionally paired).
3. Prompt your AI agent:
   > *"New Helvet app for [macOS + iOS / Web]: [purpose]. Use the [Accent Name] accent. Bootstrap `PRODUCT.md`, `DESIGN.md`, theme tokens, and icon generator from Helvet."*
4. Regenerate tokens anytime you update `tokens/tokens.json`:
   ```bash
   python3 tokens/build-tokens.py
   ```

## Registered Helvet Apps

| App | Platforms | Accent | Status |
| --- | --- | --- | --- |
| **Chiffres** | macOS, iOS, iPadOS | Swiss Vermilion (`#D63B22` / `#F2573D`) | Active |
| **Polar** | Web, iOS, iPadOS, Mac Catalyst | Alpine Cobalt (`#1F56B8` / `#5B92F5`) + dynamic artwork harmonization | Active |
| **Recetas** | macOS, iOS, iPadOS | Glacier Emerald (`#157A4B` / `#34C77B`) | Active |
| **Ward** | macOS | Signal Ochre (`#A85D00` / `#F0A32B`) | Active |
| **Press** | macOS, iOS, iPadOS | Graphite Plum (`#7E3AF2` / `#A78BFA`) | Active |
| **Licht** | macOS, iOS, iPadOS | Kiln Terracotta (`#B24A24` / `#E8825A`) | Active |
| **Aerea** | Web, iOS, iPadOS | Alpine Sky (`#0F6EA6` / `#64BFF2`) | Active |

## Engineering-Only Affiliates (Non-Chassis UI)

| App | Platforms | UI Language | Notes |
| --- | --- | --- | --- |
| **Coucou** | Rust / Raspberry Pi, iOS, macOS Simulator | *"Jouet Tactile"* (Dieter Rams × Brio) | Adopts Helvet local-first engineering, `Makefile` grammar, shared ASC config, and Visual QA harness. |
