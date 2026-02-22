# RocketLaunch - Project Context for Claude Code

## What This Is

iOS app **"Space Coast Launch"** — shows upcoming rocket launches with ActivityKit Live Activities on Lock Screen and Dynamic Island. Targets Space Coast (Cape Canaveral/KSC) users.

- **Bundle ID:** `com.henryllc.spacecoastlaunch`
- **Organization:** HENRY LLC
- **Team ID:** `5TX73VM9YP`
- **Remote:** `https://github.com/davidhenrymorgan/RocketLaunch`

## Build System

**XcodeGen** generates the `.xcodeproj` from `project.yml`. The xcodeproj is gitignored.

```bash
# After any project.yml change:
xcodegen generate

# Build (no simulator available - use SDK directly):
xcodebuild -project RocketLaunch.xcodeproj -target RocketLaunch -sdk iphoneos build CODE_SIGNING_ALLOWED=NO ONLY_ACTIVE_ARCH=NO
```

## Two Targets

1. **RocketLaunch** (iOS app) — bundle: `com.henryllc.spacecoastlaunch` — sources: `RocketLaunch/` + `Shared/`
2. **RocketLaunchLiveActivityExtension** (widget extension) — bundle: `com.henryllc.spacecoastlaunch.live-activity` — sources: `RocketLaunchLiveActivity/` + `Shared/`

Both targets compile `Shared/`. Changes to files in `Shared/` must be compatible with both targets (the widget extension cannot use UIKit, CoreLocation, or main-app-only frameworks).

## Key Files

| File | What It Does |
|---|---|
| `project.yml` | XcodeGen spec. Defines both targets, shared sources, build settings, schemes. iOS 17.0, Swift 5.9 |
| `Shared/Models/Launch.swift` | Codable models for the API response. All nested types (Provider, Vehicle, Pad, etc.) |
| `Shared/Models/LaunchAttributes.swift` | `ActivityAttributes` protocol - the contract between app and widget extension. Also has `LaunchStatus` enum |
| `RocketLaunch/Services/LaunchAPIClient.swift` | `actor` that fetches from the API. Single GET, no auth |
| `RocketLaunch/Services/DirectionCalculator.swift` | Bearing math + **static pad coordinate lookup** (API has NO lat/lon for pads) |
| `RocketLaunch/ViewModels/LaunchViewModel.swift` | Main data orchestrator. Fetches, sorts, auto-refreshes every 5 min |
| `RocketLaunch/ViewModels/LiveActivityManager.swift` | ActivityKit lifecycle: start, update, end Live Activities |
| `RocketLaunch/ViewModels/LocationManager.swift` | CLLocationManager wrapper. Falls back to Melbourne, FL (28.0836, -80.6081) |
| `RocketLaunch/Views/ContentView.swift` | Root view. NavigationStack with hero card, compass, launch list |
| `RocketLaunch/Theme/SpaceTheme.swift` | All colors, fonts, gradients, dimensions. Dark space theme |
| `RocketLaunchLiveActivity/RocketLaunchLiveActivity.swift` | ActivityConfiguration with all 4 Dynamic Island regions + Lock Screen |

## API

- **Endpoint:** `https://fdo.rocketlaunch.live/json/launches/next/5`
- **Auth:** None required (free tier)
- **Response:** `{ valid_auth, count, limit, total, last_page, result: [Launch] }`
- **Date fields:** `t0` is ISO 8601 (can be null), `sort_date` is Unix timestamp string (always present)
- **Launch date fallback chain:** `t0` -> `win_open` -> `sort_date` (see `Launch.launchDate` computed property)
- **Pad object has NO latitude/longitude** - only `name` and `location` (name, state, country). Coordinates are in `DirectionCalculator.knownPads` static lookup

## Code Patterns

- **State:** `@Observable` + `@MainActor` on all ViewModels (iOS 17 Observation framework, not ObservableObject)
- **Concurrency:** `actor` for API client, `nonisolated` delegate methods on LocationManager dispatch back to `@MainActor`
- **Environment injection:** ViewModels created as `@State` in `RocketLaunchApp.swift`, passed via `.environment()`
- **Countdown timers:** Use `Text(date, style: .timer)` everywhere - system-managed, works in Live Activities without counting toward update budget
- **Theme:** All UI values in `SpaceTheme` enum - colors, fonts, gradients, corner radii. Reference this instead of hardcoding values

## Adding New Launch Pads

If the app needs to show direction to a new pad, add its coordinates to the `knownPads` dictionary in `DirectionCalculator.swift`. The lookup matches by exact name first, then substring.

## Known Constraints

- Free API tier returns max 5 launches per request
- `t0` is frequently null for launches without a confirmed time - always handle the TBD case
- Dynamic Island only renders on physical devices, not Simulator
- Widget extension has limited framework access - don't import UIKit or CoreLocation in `Shared/` code
