# Helvet Engineering Conventions

## Data & Persistence (Local-First)
- **Apple Apps (macOS / iOS)**: Prefer a portable document/package folder (e.g., `*.<appname>/`) containing a SQLite database (via GRDB), `assets/`, `backups/`, and `manifest.json`.
  - Use a lockfile (`.lock.json`) on desktop to warn against concurrent multi-machine writes.
  - Maintain rolling daily SQLite backups (e.g. last 14 snapshots) plus pre-update / pre-migration backups.
  - For iOS companion sync over iCloud Drive, prefer read-only snapshot reads + conflict-free append-only `inbox/` event files merged by the desktop app.
- **Web Apps**: Prefer local-first storage (IndexedDB / OPFS / SQLite-WASM / JSON export-import) when offline-capable; keep backend state minimal, inspectable, and exportable.

## Platform & Stack Preferences
- **macOS / iOS**: Native SwiftUI + Swift Concurrency + shared Swift Package (`<App>Kit`) separating `<App>Core` (models, DB, business logic) from UI targets. Use `XcodeGen` (`project.yml`) for reproducible `.xcodeproj` generation.
- **Web**: Lean TypeScript + semantic HTML + CSS custom properties (`helvet-tokens.css`). Prefer Vite or static-first frameworks over heavy runtime stacks. Avoid utility-class soup when clean semantic CSS tokens suffice.

## Ergonomics & Accessibility
- **Keyboard-First**: Wire `⌘N`, `⌘K` (search/command), `⌘S`, `⌘1–9` (sections), `Esc` (dismiss), and arrow-key list navigation by default.
- **Adaptive Appearance**: Test every screen in both Light Mode and Dark Mode before shipping.
- **Locale & Formatting**: Store dates in ISO 8601 UTC; format monetary amounts with exact `Decimal` strings; keep UI labels concise in English while supporting multilingual user content (FR / EN / DE).

## Release & Hygiene
- Keep `PRODUCT.md` and `DESIGN.md` at the root of every Helvet repo (compatible with `impeccable` schemas).
- Keep a clean `Makefile` or `scripts/` folder for one-command build, icon generation, and release packaging.
- Document every breaking schema change as an explicit, idempotent migration.
