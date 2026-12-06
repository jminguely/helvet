# Helvet Anti-Patterns (Hard Guardrails)

When generating UI or architecture for any Helvet app, **never** do the following:

## Visual Anti-Patterns
- **No stock system blue**: Never leave default macOS/iOS `.accentColor`/`.tint` blue or browser `#0000EE` links. Always override global tint to `inkPrimary`.
- **No rainbow status badges**: Never color-code every badge with pastel pink/purple/blue/green backgrounds. Use uniform monochrome pills (`surfaceSubtle` + `hairline`) with a `5.5pt` semantic dot.
- **No multi-accent clutter**: Never use the app's precision accent on more than one CTA per view, or for decorative borders/headers/charts.
- **No AI-slop aesthetics**: No purple-cyan hero gradients, no glassmorphism blur soup, no glowing neon shadows, no floating sparkle (`✨`) icons, no generic marketing illustrations.
- **No unaligned numbers**: Never render currencies, totals, counts, dates, or durations without `monospacedDigit()` / `font-variant-numeric: tabular-nums`.
- **No white-bordered iOS icons**: Never copy a macOS padded squircle PNG into an iOS `AppIcon.appiconset`. iOS icons must be full-bleed, opaque `1024×1024` RGB.

## Product & UX Anti-Patterns
- **No forced cloud/auth walls**: Never require sign-up, login, or internet connectivity for core local functionality.
- **No modal nagware**: No "What's new" popups on launch, no rating prompts, no multi-step onboarding carousels. Launch directly into useful work.
- **No hidden destructive actions**: Never delete user data silently; use clear confirmations or recoverable backups.

## Engineering Anti-Patterns
- **No floating-point money**: Never store or calculate currency in `Double`/`Float`. Use `Decimal` (Swift) or integer minor units / decimal strings (SQLite/JS).
- **No sprawling dependency trees**: Do not pull in heavy UI component libraries (MUI, Chakra, Bootstrap) on Web or unnecessary CocoaPods/SPM packages on Apple when semantic CSS or native SwiftUI suffices.
