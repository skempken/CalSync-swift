# CalSync

A native macOS menu bar app that automatically syncs placeholder events between multiple Apple calendars.

## How It Works

If you use several calendars (employer, clients, personal), you often want others to see your availability without revealing the details of your events. As soon as you create an event in one calendar, CalSync automatically creates "Unavailable" placeholders in all other configured calendars.

**Example:** With 3 configured calendars, each event creates 2 placeholders (one in each of the other calendars).

## Features

- **Menu bar app** – Runs unobtrusively in the menu bar, no Dock icon
- **Automatic sync** – Configurable intervals (5/15/30 min, 1/2 h)
- **Manual sync** – Anytime with a click or ⌘S
- **Configurable placeholder title** – Default: "Unavailable"
- **Smart filtering** – Ignores declined, pending, and "Free" events
- **Availability mapping** – Carries over out-of-office and tentative status
- **Launch at login** – Optional
- **Localized** – English and German
- **Native performance** – Written entirely in Swift, about 640 KB

## Requirements

- macOS 27.0 or later
- Apple Silicon (arm64)

## Installation

```bash
git clone https://github.com/skempken/CalSync-swift.git
cd CalSync-swift
xcodegen generate
xcodebuild -project CalSync.xcodeproj -scheme CalSync -configuration Release build
```

The finished app is located at:
```
~/Library/Developer/Xcode/DerivedData/CalSync-*/Build/Products/Release/CalSync.app
```

## Usage

### Initial Setup
1. Launch the app
2. Allow calendar access (system prompt)
3. Open Settings (⌘,)
4. Select at least 2 calendars
5. Optional: adjust the sync interval and placeholder title

### Menu Bar Menu
- **Sync Now** (⌘S) – Trigger a manual sync
- **Auto-Sync** – Turn automatic sync on or off
- **Settings…** (⌘,) – Open the configuration
- **Quit** (⌘Q) – Quit the app

### Settings

| Tab | Options |
|-----|---------|
| General | Placeholder title, sync interval, days ahead, launch at login |
| Calendars | Selection of calendars to sync |
| About | Version and copyright |

## Technical Details

### Sync Logic
- Bidirectional sync between all calendar pairs
- Change detection via a SHA256 hash of the event attributes
- Tracking marker in the placeholder's notes field:
  ```
  [CALSYNC:{"tid":"abc12345","src":"event-id","scal":"cal-id","hash":"...","sstart":"..."}]
  ```

### Filter Rules
The following events are **not** synced:
- CalSync's own placeholders (already synced)
- Events marked as "Free"
- Pending invitations (not yet answered)
- Declined events

### Availability Mapping
| Source event | Placeholder |
|--------------|-------------|
| Out of office | Out of office |
| Tentative | Tentative |
| Other | Busy |

## Project Structure

```
CalSync/
├── CalSyncApp.swift           # App entry point
├── Localizable.xcstrings      # UI strings (English source, German translation)
├── InfoPlist.xcstrings        # Localized Info.plist strings
├── Models/                    # Data models
├── Services/                  # Sync engine, EventKit, background sync
├── ViewModels/                # App state, settings store
├── Views/                     # SwiftUI views
└── Utilities/                 # Constants
```

## Development

### Prerequisites
- Xcode 27+
- xcodegen (`brew install xcodegen`)

### Build
```bash
xcodegen generate
open CalSync.xcodeproj
```

### Regenerating the Project File
After changes to the file structure:
```bash
xcodegen generate
```

### Localization
English is the source language. UI texts are written in English in the code; German translations live in `CalSync/Localizable.xcstrings`. New strings are extracted automatically when building in Xcode and need a German translation in the catalog.

## License

MIT License – see [LICENSE](LICENSE)

## Author

© 2025–2026 Sebastian Kempken
