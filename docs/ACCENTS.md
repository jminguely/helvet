# Helvet Precision Accents Catalog

Every Helvet app uses the shared monochrome chassis (`docs/DESIGN.md`) plus **exactly one** precision accent from this catalog.

All accents are calibrated for:
- **Light (`accent.light`)**: ≥4.5:1 contrast on `#FFFFFF` and `#F6F6F8`.
- **Dark (`accent.dark`)**: ≥4.8:1 contrast on `#19191D` and `#0E0E10`.
- **Light (`accent.light`)**: ≥4.5:1 contrast on `#FFFFFF` and `#F5F4F1`.
- **Dark (`accent.dark`)**: ≥4.8:1 contrast on `#19191B` and `#0B0B0C`.
- **CTA Fill (`accent.fill`)**: ≥4.5:1 contrast with `#FFFFFF` button label in both Light and Dark mode.

| Key | Name | Light | Dark | CTA Fill | Hover (Light / Dark) | Character / Best For | Assigned App |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `vermilion` | **Swiss Vermilion** | `#D63B22` | `#F2573D` | `#D63B22` | `#BF321B` / `#C9341C` | SBB station clock, finance, accounting, precision admin | **Chiffres** |
| `cobalt` | **Alpine Cobalt** | `#1F56B8` | `#5B92F5` | `#1F56B8` | `#194799` / `#2864CC` | Technical tools, developer utilities, networking, docs | *Available* |
| `cobalt` | **Alpine Cobalt** | `#1F56B8` | `#5B92F5` | `#1F56B8` | `#194799` / `#2864CC` | Media instruments, technical tools, networking, docs | **Polar** |
| `sky` | **Alpine Sky** | `#0F6EA6` | `#64BFF2` | `#0F6EA6` | `#0B5683` / `#1278B5` | Aviation, mapping, navigation, atmospheric instruments | **Aerea** |
| `emerald` | **Glacier Emerald** | `#157A4B` | `#34C77B` | `#157A4B` | `#11653E` / `#1B8F59` | Health, habits, personal knowledge, culinary craft | **Recetas** |
| `amber` | **Signal Ochre** | `#A85D00` | `#F0A32B` | `#A85D00` | `#8C4D00` / `#C26B00` | Audio, music gear, creative studio, field recording | *Available* |
| `amber` | **Signal Ochre** | `#A85D00` | `#F0A32B` | `#A85D00` | `#8C4D00` / `#C26B00` | Security vaults, audio, music gear, creative studio | **Ward** |
| `plum` | **Graphite Plum** | `#7E3AF2` | `#A78BFA` | `#6D28D9` | `#5B21B6` / `#7C3AED` | Writing, notes, media curation, design tools | **Press** |
| `terracotta` | **Kiln Terracotta** | `#B24A24` | `#E8825A` | `#B24A24` | `#963D1C` / `#C4552B` | Gardening, botanical craft, terracotta pots, sunlit studio | **Licht** |

## Dynamic Artwork Harmonization (Media Apps)
Media-centric apps (such as **Polar**) may dynamically harmonize their **single** active precision accent with the currently loaded artwork (e.g. podcast cover art) provided that:
1. The registered catalog accent (`cobalt` for Polar) remains the default and fallback when artwork is absent or monochrome.
2. Every dynamically derived Light, Dark, and CTA fill color is clamped to meet WCAG AA contrast (≥4.5:1 text-on-surface and white-on-CTA-fill).
3. Only one active accent is ever rendered on screen at a time — never mix the fallback accent and artwork accent.

## Rules for Adding a New Accent
1. Never use neon/saturated web defaults (`#007AFF`, `#00FF00`, `#FF00FF`).
2. Verify WCAG AA contrast (≥4.5:1) for both text-on-surface and white-on-CTA-fill.
3. Register the accent in `tokens/tokens.json` and update this table when claiming it for an app.
