# Helvet Philosophy & Values

Helvet builds quiet, durable tools inspired by Swiss railway timetables, Dieter Rams industrial design, and local-first software craftsmanship.

## The 5 Studio Pillars

### 1. Local-First & User-Owned Data
- The user's data lives on their device in open, portable formats (SQLite, Markdown, JSON, self-contained `.package` folders) — never trapped behind a proprietary cloud API.
- Zero forced accounts, zero mandatory subscriptions, zero telemetry or tracking pixels.
- Cloud sync (e.g. iCloud Drive, Git, or user-chosen folders) is an optional transport layer, never a prerequisite for the app to launch or work offline.
- Export is a first-class feature, not an afterthought.

### 2. Calm, Focused Utility
- Software should feel like a precision instrument, not a slot machine.
- Show what is needed for the task at hand; keep rarely changed settings one step away.
- Zero dark patterns, zero upsell banners, zero onboarding carousels, zero gratuitous animations or AI-slop flourishes.
- Keyboard-first on desktop and web: every frequent action has a predictable shortcut and clear focus state.

### 3. Native-First Craft
- Respect each platform's physics and ergonomics: true SwiftUI on macOS and iOS/iPadOS; lean, fast, semantic HTML/CSS on the Web.
- Both **Light Mode** and **Dark Mode** are first-class citizens — designed together with verified AA contrast, never inverted as an afterthought.
- Instant startup, crisp layout stability, and zero visual jitter.

### 4. Swiss / European Precision
- Numbers, dates, durations, and currencies are sacred: always aligned with tabular numerals (`monospacedDigit()` / `tabular-nums`), unambiguous ISO or locale-appropriate formatting, and exact decimal arithmetic for financial values.
- UI chrome defaults to crisp, concise English unless an app explicitly targets another language; user-facing outputs (documents, exports) are built ready for multilingual locales (FR / EN / DE).

### 5. Pragmatic Engineering
- Prefer boring, rock-solid dependencies (SQLite/GRDB, standard platform APIs) over sprawling frameworks.
- Keep architecture legible and modular: clean separation between core domain/storage logic and platform UI.
- Ship with automated integrity checks, backups before destructive migrations, and clean semantic releases.
