# Helvet Engineering Conventions

## Data & Persistence (Local-First)
- **Apple Apps (macOS / iOS)**: Standardize on **local SQLite (via GRDB) inside an App Group container (`group.ch.helvet.<app>`) + Apple `CKSyncEngine` CloudKit sync + optional zone-wide `CKShare` household sharing**:
  - Works 100% offline with zero third-party servers, zero forced accounts, and zero subscriptions.
  - Private DB syncs silently across the user's own devices; optional zone-wide `CKShare` enables live household/partner collaboration over Apple's Shared DB (reference implementation: **Recetas** `HouseholdSyncCoordinator`).
  - Maintain rolling backups and idempotent `DatabaseMigrator` schema migrations; expose portable export/import archives (`.recetas`, `.licht`, `.chiffres`, OPML, Markdown) as first-class backup and interchange formats — **not** as the sync transport.
  - Hardware/vault apps with specialized sync targets (e.g. **Ward** SQLCipher + Bitwarden/Vaultwarden, **Coucou** Rust/UniFFI + `iroh` P2P QUIC) remain explicit domain-driven exceptions.
- **Web Apps**: Prefer local-first storage (IndexedDB / OPFS / SQLite-WASM / JSON export-import) when offline-capable; keep backend state minimal, inspectable, and exportable.

## Platform & Stack Preferences
- **macOS / iOS**: Native SwiftUI + Swift Concurrency + shared Swift Package (`<App>Kit`) separating `<App>Core` (models, DB, business logic) from UI targets. Use `XcodeGen` (`project.yml`) for reproducible `.xcodeproj` generation.
- **Cross-Platform / Embedded Shared Core (Rust + UniFFI)**: When an app shares crypto, networking, storage, or state-machine logic with Linux/embedded targets or Android, put the shared core in a Rust crate (`<app>-core`) compiled to an Apple `XCFramework` via **UniFFI** while keeping the Apple UI 100% native SwiftUI.
- **Hardware & Simulator Testability**: Abstract hardware-dependent transports (BLE, NFC, Camera, sensors) behind Swift protocols with a local mock/loopback adapter compiled strictly under `#if DEBUG && targetEnvironment(simulator)` so 100% of flows remain testable on macOS without shipping debug paths to TestFlight/Release.
- **Web**: Lean TypeScript + semantic HTML + CSS custom properties (`helvet-tokens.css`). Prefer Vite or static-first frameworks over heavy runtime stacks. Avoid utility-class soup when clean semantic CSS tokens suffice.

## Ergonomics & Accessibility
- **Keyboard-First**: Wire `⌘N`, `⌘K` (search/command), `⌘S`, `⌘1–9` (sections), `Esc` (dismiss), and arrow-key list navigation by default.
- **Just-in-Time OS Permissions**: Never request Microphone, Camera, Bluetooth, or Notifications in a burst on first launch. Request each permission at the exact moment the user triggers the action, preceded by a brief plain-language explanation.
- **Adaptive Appearance & Visual QA**: Test every screen in Light Mode, Dark Mode, and XXL Dynamic Type before shipping using the studio Visual QA harness (`make qa` / `make qa-full` / `make sim-seed`). See `docs/VISUAL_QA.md` for the `#if DEBUG` launch-arg protocol, `helvet.*` accessibility ID contract, and HTML contact sheet generator.
- **Locale & Formatting**: Store dates in ISO 8601 UTC; format monetary amounts with exact `Decimal` strings; keep UI labels concise in English while supporting multilingual user content (FR / EN / DE).

## Release & Hygiene
- Keep `PRODUCT.md` and `DESIGN.md` at the root of every Helvet repo (compatible with `impeccable` schemas).
- Document every breaking schema change as an explicit, idempotent migration.

### Auto-Bump Release Convention
- Every `make release*` command **auto-bumps `patch` by default** (and increments `CURRENT_PROJECT_VERSION` by `+1` on iOS).
- Support the same Make variables across all repos:
  - `BUMP=patch|minor|major` (`BUMP=none` on iOS keeps `MARKETING_VERSION` unchanged and increments the build number only)
  - `VERSION=X.Y.Z` (explicit version, mutually exclusive with `BUMP` — scripts must reject combining both)
  - `YES=1`, `SKIP_TESTS=1`, `SKIP_QA=1` (where applicable)
- **GitHub Release / OTA targets** (e.g., `make release-pi` in embedded/Rust repos):
  - When neither `VERSION` nor `BUMP` is given, check remote tags with `gh release view "v${VERSION}" --repo "$GH_REPO"` and auto-bump `patch` until a free tag is found.
  - When an explicit `VERSION` or `BUMP` is given, fail fast **before** running tests or cross-compiling if that tag already exists.
- **Clean rollback**: back up version manifests (`project.yml`, `Cargo.toml`, etc.) and restore them via an `EXIT` trap on failure or dry-run; only drop the backup once publishing succeeds.

## Helvet Standard Command Grammar (`Makefile`)
Every Helvet repository exposes the same `Makefile` verbs (with `make help` as `.DEFAULT_GOAL`) so switching between projects requires zero muscle-memory change:

| Target | Purpose |
| --- | --- |
| `make help` | Default target — prints available commands for the repo |
| `make dev` | Start local dev server or regenerate & open Xcode project (`dev-ios` in monorepos) |
| `make test` | Run the repo's fast unit test suite (`swift test`, `cargo test`, `pytest`, `npm test`) |
| `make qa` | Run fast Visual QA & UI tour (iPhone Light + Dark) into `dist/qa/latest/index.html` |
| `make qa-full` | Run full Visual QA matrix (iPhone Light/Dark/XXL + iPad + macOS) |
| `make test-e2e` | Run slower end-to-end tests (defaults to `make qa-full` on Apple apps) |
| `make sim-seed` | Boot iPhone Simulator with isolated `--helvet-qa-seed` fixture data for manual inspection |
| `make security-check` | *(Optional)* Run strict linters, dependency CVE audit (`cargo audit` / `npm audit`), and adversarial security tests |
| `make install` | Build Release macOS app and install to `/Applications/<App>.app` |
| `make branding` | Regenerate app icons and brand assets |
| `make clean` | Remove local build artifacts (`dist/`, `DerivedData/`, etc.) |
| `make release-check` | Preflight check for primary release |
| `make release` | Cut & publish primary release (auto-bumps `patch` by default; optional `BUMP=patch\|minor\|major` or `VERSION=x.y.z`, `YES=1`) |
| `make release-dry` | Dry-run primary release into `dist/` without tagging or publishing |
| `make release-ios-check` | Preflight check for Apple TestFlight / App Store Connect |
| `make release-ios` | Test → auto-bump `patch` + build (optional `BUMP=patch\|minor\|major\|none` or `VERSION=x.y.z`) → `xcodegen` → archive → upload to TestFlight → commit & push |
| `make release-ios-dry` | Archive & export IPA locally into `dist/` without uploading or committing (restores `project.yml`) |

### macOS Direct Distribution (Developer ID + Notarized DMG + Sparkle 2)
- Canonical macOS release scripts live in `templates/scripts/release-mac.sh`, `release-check.sh`, and `update_appcast.py`.
- All Helvet macOS apps distribute universal (`arm64` + `x86_64`) Developer ID-exported, notarized & stapled ZIP + DMG binaries with **Sparkle 2** EdDSA-signed appcast feeds hosted on the public `jminguely/helvet` repository:
  - Release tag: `<slug>-v<VERSION>` (local source tag `v<VERSION>`)
  - Rolling appcast release tag: `appcasts` containing `<slug>.xml`
  - Keychain Sparkle EdDSA account: `ch.helvet.<slug>` (legacy apps may override `SPARKLE_ACCOUNT` in `scripts/helvet.conf`)
  - Notary keychain profile: `helvet-notary`
- `release-mac.sh` auto-bumps `patch` by default (`BUMP=patch|minor|major` or `VERSION=X.Y.Z`), runs tests and Visual QA gate (`SKIP_QA=1`), and rolls back `project.yml` cleanly on failure or dry-run.

### Shared Studio Credentials & Config
- **Per-repo config (`scripts/helvet.conf`)**: Declares `APP_NAME`, `APP_SLUG`, `IOS_DIR`, `IOS_PROJECT`, `IOS_SCHEME` (leave empty for macOS-only apps), `IOS_PRODUCT_NAME`, `MAC_SCHEME`, `MAC_PRODUCT_NAME`, `MAC_IS_CATALYST` (`0`/`1`), `QA_UI_TEST_TARGET`, `QA_IOS_BUNDLE_ID`, `ACCENT_HEX`, `TEST_CMD`, `PRE_BUILD_CMD`, `SPARKLE_ACCOUNT`, `APPCAST_ASSET`, `RELEASE_TAG_PREFIX`, and optional `TEAM_XCCONFIG` so the reusable scripts from `templates/scripts/` work unchanged across repos.
- **Version source of truth**: Store `MARKETING_VERSION` and `CURRENT_PROJECT_VERSION` in `project.yml` and reference them via `$(MARKETING_VERSION)` / `$(CURRENT_PROJECT_VERSION)` in `Info.plist`. Only set `ITSAppUsesNonExemptEncryption = false` when the app uses solely standard OS HTTPS/TLS or verified exempt encryption; apps bundling custom/E2EE application-layer cryptography (e.g. `iroh`, NaCl/ChaCha20-Poly1305 messaging) must verify Apple Export Compliance requirements before public App Store distribution.
- **Shared App Store Connect API Key (`~/.appstoreconnect/helvet.env`)**: All Helvet apps under the studio Apple team load `ASC_KEY_ID` and `ASC_ISSUER_ID` from `~/.appstoreconnect/helvet.env` first (falling back to `~/.appstoreconnect/<app>.env` only if `helvet.env` is absent, unless `ASC_CONFIG_FILE` is explicitly overridden) and the `.p8` key from `~/.appstoreconnect/private_keys/AuthKey_<KEY_ID>.p8`.
