# Helvet Visual QA & Simulator Seeding Standard

Every Helvet Apple app (iOS / iPadOS / macOS) ships a zero-dependency, reproducible Visual QA and Simulator Seeding harness built entirely on first-party Apple tooling (`XCUITest`, `xcrun simctl`, SwiftUI `#if DEBUG`).

The goal is threefold:
1. **Catch layout bugs before users do** — wrapping, clipped pills, stretched steppers, Dark Mode contrast issues, and XXL Dynamic Type breakage across iPhone, iPad, and macOS.
2. **Never touch real user data** — QA seeding always runs against an isolated in-memory/scratch database and disables real iCloud/Keychain/OS-permission side effects.
3. **Evolve smoothly with every feature** — adding a new screen or flow takes one small step in the app's UI tour, and releases run the visual gate automatically.

---

## 1. Universal `#if DEBUG` Launch-Argument Protocol

All QA launch hooks MUST compile strictly under `#if DEBUG` so test fixtures and debug routes **never** ship in TestFlight or Release builds.

| Launch Argument | Behavior |
| --- | --- |
| `--helvet-qa-seed` | Boots an isolated in-memory SQLite DB + temp assets folder populated with deterministic stress-test fixtures. Disables real CloudKit sync, Keychain reads/writes, `UserDefaults` mutation, and OS notification prompts. |
| `--helvet-qa-empty` | Same isolated sandbox, but with an empty database so empty states are verified cleanly. |
| `--helvet-qa-appearance light\|dark` | Optional forced `ColorScheme` override for deterministic capture. |
| `--helvet-qa-capture <dir>` | *(macOS)* Self-driving native capture mode: renders every key screen/sheet inside an `NSWindow` in both Light (`.aqua`) and Dark (`.darkAqua`) appearance using `NSView.cacheDisplay(in:to:)`, writes PNGs to `<dir>/mac_light/` and `<dir>/mac_dark/`, and calls `NSApp.terminate(nil)`. Requires **zero** Accessibility or Screen Recording permissions. |

---

## 2. Stress-Test Fixture Guidelines

Seed data should intentionally stress UI layouts rather than showing idealized 3-word happy paths:
- **Mixed media & fallback surfaces**: Include both sample hero images (programmatically generated into the scratch folder via CoreGraphics to keep git binary-free) and typographic fallback cards.
- **Long & multilingual strings**: Include multi-line titles (EN / FR / DE), long subtitles, fractions (`1/3`, `2 1/2`), and tabular numbers.
- **All domain states**: Populate badges, diff states, active timers/progress, multi-item lists, and grouped sections.
- **Deterministic ordering & timestamps**: Use fixed `Date(timeIntervalSince1970: ...)` values and staggered `updatedAt` timestamps so every run produces identical card ordering and clock/date labels.
- **Suppress interrupting OS prompts**: Guard `UNUserNotificationCenter.requestAuthorization`, Camera, or CloudKit prompts behind `if HelvetQALaunchConfig.current.isActive { return }` (under `#if DEBUG`) so system alerts never photobomb screenshots.

---

## 3. Stable Accessibility ID Contract (`helvet.*`)

UI tests must NEVER rely on brittle localized button prose when an identifier can be attached. Follow the dot-separated contract:

```
helvet.<screen>.<element>
```

Examples:
- `helvet.tab.recipes`, `helvet.rail.settings`
- `helvet.library.search`, `helvet.library.card.0`, `helvet.library.emptyState`
- `helvet.detail.startCooking`, `helvet.detail.servingsPlus`, `helvet.detail.unitPicker`
- `helvet.groceries.stagePicker`, `helvet.groceries.shopButton`
- `helvet.settings.syncStatus`

---

## 4. Two-Tier Matrix & Standard Command Grammar

Copy `templates/scripts/qa.sh` into `<repo>/scripts/qa.sh`, configure `scripts/helvet.conf`, and wire these standard `Makefile` targets. The single unified `qa.sh` supports all 4 Apple target shapes:

- **Universal iOS + native macOS** (`IOS_SCHEME` + `MAC_SCHEME`) — e.g. Chiffres, Recetas, Press, Licht
- **iOS-only** (`IOS_SCHEME`, empty `MAC_SCHEME`) — e.g. Aerea, Coucou
- **iOS + Mac Catalyst** (`IOS_SCHEME` + `MAC_SCHEME` + `MAC_IS_CATALYST=1`) — e.g. Polar
- **macOS-only** (`IOS_SCHEME=""`, `MAC_SCHEME`) — e.g. Ward (fast = Light + Dark, full = Light + Dark + XXL via `--helvet-qa-full`)

| Command | Matrix & Purpose | Typical Time |
| --- | --- | --- |
| `make sim-seed` | Boots iPhone Simulator and launches the Debug app interactively with `--helvet-qa-seed` for manual visual inspection. | ~15–25s |
| `make qa` | **Fast inner-loop QA**: builds `XCUITest` once (`build-for-testing`), runs iPhone Light + Dark (`test-without-building`), generates HTML contact sheet. | ~45–90s |
| `make qa-full` (`make test-e2e`) | **Full pre-release matrix**: iPhone (Light, Dark, XXL Dynamic Type) + iPad (Light, Dark) + macOS (Light, Dark). | ~4–7 min |
| `make qa OPEN=1` | Same as above and opens `dist/qa/latest/index.html` in the browser. | — |

### Pre-Release Gate Integration
- Keep `make test` fast (<5s unit tests only).
- `make release` and `make release-ios` invoke `./scripts/qa.sh --fast` automatically before archiving, with a `SKIP_QA=1` (`--skip-qa`) escape hatch matching `SKIP_TESTS=1`.

---

## 5. Review Output (`dist/qa/latest/`, Gitignored)

Each run writes to `dist/qa/<YYYYMMDD-HHMMSS>/` and updates the symlink `dist/qa/latest/`:
- `index.html` — Self-contained local Helvet contact sheet (side-by-side matrix cards per screen across Light / Dark / XXL / iPad / macOS, backdrop toggle, click-to-zoom lightbox, pass/fail pills).
- `summary.json` — Machine-readable variant pass/fail status and screenshot inventory.
- `<variant>/<NN_screen>.png` — Raw PNGs directly inspectable by humans and AI coding agents.

`dist/` is gitignored by default — zero golden-image churn in git history.

---

## 6. Evolving With Every New Feature (PR Checklist)

Whenever you add a new screen, sheet, or visual state to a Helvet app:
1. Add `helvet.<screen>.<element>` accessibility identifiers to the new interactive controls.
2. Add one scenario step to `UITests/<App>QATourUITests.swift` (and `HelvetMacQACaptureRunner` if macOS ships the view).
3. Add any new domain edge case to `HelvetQAFixtures`.
4. Run `make qa` (or `make qa-full` before cutting a release) and inspect `dist/qa/latest/index.html`.

---

## 7. Native Layout Lessons Verified by Visual QA

Keep these proven rules in mind when building SwiftUI views across iOS, iPadOS, and macOS:
- **Dedicated square icon button style**: Never apply padded text-button styles (`padding(.horizontal, 14)`) to `-`/`+` steppers or icon-only controls; use a dedicated square `IconButtonStyle` (`minWidth/minHeight: 44pt` iOS / `30pt` macOS) so adjacent labels and pills never crush vertically.
- **Protect pills & tabular figures from wrapping**: Apply `.lineLimit(1)` and `.fixedSize(horizontal: true, vertical: false)` on `MicroDotPill` and compact numeric labels (e.g., `4 servings`, `Prep 10 min`).
- **Explicit disabled states on custom `ButtonStyle`s**: Read `@Environment(\.isEnabled)` and dim opacity (`0.42–0.45`) so disabled primary/secondary CTAs are visually unmistakable.
- **Solid monochrome macOS rail**: Prefer an explicit `HStack(spacing: 0)` with a fixed `224pt` `HelvetTheme.rail` + 1px hairline border over `NavigationSplitView`'s translucent floating glass sidebar (keeps the Swiss chassis crisp and renders reliably in offscreen captures).
- **macOS grouped settings**: Use `Form { ... }.formStyle(.grouped)` inside a centered readable measure (`maxWidth: 780`) rather than `List`, so section footers wrap cleanly instead of truncating.
- **Top-align mixed-height iPad grids**: Use `GridItem(.adaptive(...), alignment: .top)` in `LazyVGrid` whenever photo cards and compact typographic cards share a grid.
