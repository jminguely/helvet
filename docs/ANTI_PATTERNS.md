# Helvet Anti-Patterns (Hard Guardrails)

When generating UI or architecture for any Helvet app, **never** do the following:

## Visual Anti-Patterns
- **No stock system blue**: Never leave default macOS/iOS `.accentColor`/`.tint` blue or browser `#0000EE` links. Always override global tint to `inkPrimary`.
- **No boxed card soup**: Never wrap every list row or data section in hairline-bordered rectangles on a gray background when pure white/obsidian `canvas` whitespace and borderless `surface` tonal tiles suffice. Never nest cards inside cards.
- **No kickers or eyebrows above headings**: Let bold display headings speak on their own; place category tags and metadata cleanly below the heading.
- **No rainbow status badges**: Never color-code every badge or stat tile with pastel pink/purple/blue/green backgrounds. Use uniform monochrome tonal surfaces (`surface`) with `6pt` semantic micro-indicators.
- **No multi-accent clutter**: Never use the app's precision accent on more than one CTA per view, or for decorative borders/headers/charts.
- **No un-dimmed disabled buttons**: Custom `ButtonStyle`s must read `@Environment(\.isEnabled)` and visually dim (`0.42–0.45`) when disabled.
- **No AI-slop aesthetics**: No purple-cyan hero gradients, no glassmorphism blur soup, no glowing neon shadows, no floating sparkle (`✨`) icons, no generic marketing illustrations, no emoji standing in for an icon system.
- **No unaligned numbers**: Never render currencies, totals, counts, dates, or durations without `monospacedDigit()` / `font-variant-numeric: tabular-nums`.
- **No white-bordered iOS icons**: Never copy a macOS padded squircle PNG into an iOS `AppIcon.appiconset`. iOS icons must be full-bleed, opaque `1024×1024` RGB.

## Product & UX Anti-Patterns
- **No forced cloud/auth walls**: Never require sign-up, login, or internet connectivity for core local functionality.
- **No modal nagware**: No "What's new" popups on launch, no rating prompts, no multi-step onboarding carousels. Launch directly into useful work.
- **No permission ambush**: Never fire multiple OS permission prompts (Microphone, Camera, Bluetooth, Notifications) in a burst at launch. Ask just-in-time with clear context.
- **No hidden destructive actions**: Never delete user data silently; use clear confirmations or recoverable backups.

## Engineering Anti-Patterns
- **No floating-point money**: Never store or calculate currency in `Double`/`Float`. Use `Decimal` (Swift) or integer minor units / decimal strings (SQLite/JS).
- **No sprawling dependency trees**: Do not pull in heavy UI component libraries (MUI, Chakra, Bootstrap) on Web or unnecessary CocoaPods/SPM packages on Apple when semantic CSS or native SwiftUI suffices.
