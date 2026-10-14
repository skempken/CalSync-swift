# CalSync

Native macOS menu bar app (SwiftUI, MVVM with services) that syncs placeholder events between multiple Apple calendars.

Swift 6.0, macOS 27.0+, arm64 only, no sandbox and no App Store signing (local use). Older macOS versions do not need to be supported; `#available` checks for earlier versions are unnecessary.

## Build and Verification

The Xcode project is generated from `project.yml`. Run `xcodegen generate` after adding, moving, or deleting files; do not edit `CalSync.xcodeproj` by hand. Entitlements are defined in `project.yml` as well, because `xcodegen` overwrites `CalSync.entitlements` with the properties listed there.

```bash
xcodegen generate
xcodebuild -project CalSync.xcodeproj -scheme CalSync -configuration Debug build
```

There are no tests. A successful debug build is the only automated check; behavior against real calendars can only be verified manually in the running app.

## Localization

English is the source language, with a German translation. Always write UI text in English in the code: as a string literal in SwiftUI views (`Text("…")`), otherwise via `String(localized:)`. Every new or changed text needs a German entry in `CalSync/Localizable.xcstrings`; strings from `Info.plist` live in `CalSync/InfoPlist.xcstrings`. The `*.stringsdata` files generated during the build show whether code and catalog match.

## Stable Formats in the Calendars

Placeholders carry a tracking marker in their notes field (`CalSync/Models/PlaceholderInfo.swift`):

```
[CALSYNC:{"tid":"...","src":"...","scal":"...","hash":"...","sstart":"..."}]
```

Do not change the marker, its key names, or the date format of `sstart` (ISO 8601, UTC). Otherwise the app no longer recognizes existing placeholders in the calendars and creates duplicates.

The event hash (`CalSync/Services/EventTracker.swift`) should stay stable too. Changing it does not create duplicates, but causes all placeholders to be updated on the next sync.

## Orientation

- `ChangeDiffer.swift`: filter rules for which events get synced
- `SyncEngine.swift`: creating, updating, and deleting placeholders
- `SettingsStore.swift`: settings as a UserDefaults wrapper
- EventKit raw values: availability 0=Busy, 1=Free, 2=Tentative, 3=Unavailable; participant status 1=Pending, 2=Accepted, 3=Declined, 4=Tentative
