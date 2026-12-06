# Helvet Iconography

All Helvet app icons belong to one recognizable physical family — inspired by anodized Braun/Leica hardware and Swiss railway signage.

## Visual Anatomy

1. **Casing**: Anodized obsidian-graphite vertical linear gradient:
   - Top sheen: `#2F3238` (`sRGB 0.185, 0.195, 0.220`)
   - Mid obsidian: `#1B1C21` (`sRGB 0.105, 0.112, 0.128`)
   - Deep base: `#111216` (`sRGB 0.068, 0.072, 0.085`)
   - Subtle top radial studio glow: white at `9.5%` → `0%`.
2. **Primary Glyph**: Minimalist, bold geometric silhouette in luminous **Swiss Ivory** (`#F8F7F4`, `sRGB 0.972, 0.968, 0.955`), height ≈ `56.5%` of the icon plate, with subtle downward ambient depth shadow.
3. **Single Precision Accent**: One small, meaningful functional element inside the glyph (e.g., the `=` key in Chiffres, a playhead, a needle, a lens dot) rendered in the app's registered accent color.
4. **In-App Brand Mark (`BrandMark`)**: Monochrome template version of the same geometric glyph (no casing, `84%` height) for toolbars, empty states, and web favicons.

---

## Platform Export Rules (Critical)

| Platform | Canvas & Masking | Alpha Channel | Notes |
| --- | --- | --- | --- |
| **macOS** | `824 / 1024` centered squircle (`cornerR = plateSize * 0.225`) with subtle drop shadow and `1px` white `14%` inner specular rim | **Yes** (transparent margin around squircle) | Export all 10 HIG sizes (`16×16` to `512×512@2x`). |
| **iOS / iPadOS** | **Full-bleed** `1024×1024` square (no outer squircle, no drop shadow, no margin) | **No** (opaque RGB, `noneSkipLast`) | iOS applies its own squircle mask; any transparency flattens to white and creates an unwanted white border. |
| **Web (Favicon / PWA)** | Full-bleed `512×512` & `180×180` (`apple-touch-icon`) + crisp SVG favicon with `22.5%` rounded rect | SVG: transparent outside rounded rect; `apple-touch-icon`: opaque RGB | Keep the glyph legible at `16×16` and `32×32`. |

Use `templates/generate-icon.swift` to generate macOS + iOS assets from a single vector drawing function.
