# CalSync

Native macOS-Menubar-App (SwiftUI, MVVM mit Services), die Platzhalter-Termine zwischen mehreren Apple-Kalendern synchronisiert.

Swift 6.0, macOS 27.0+, nur arm64, ohne Sandbox und ohne App-Store-Signing (lokale Nutzung). Ältere macOS-Versionen müssen nicht unterstützt werden; `#available`-Weichen für frühere Versionen sind unnötig.

## Build und Verifikation

Das Xcode-Projekt wird aus `project.yml` generiert. Nach dem Anlegen, Verschieben oder Löschen von Dateien `xcodegen generate` ausführen; `CalSync.xcodeproj` nicht von Hand bearbeiten.

```bash
xcodegen generate
xcodebuild -project CalSync.xcodeproj -scheme CalSync -configuration Debug build
```

Es gibt keine Tests. Ein erfolgreicher Debug-Build ist die einzige automatische Prüfung; Verhalten gegenüber echten Kalendern lässt sich nur manuell in der laufenden App prüfen.

## Stabile Formate in den Kalendern

Platzhalter tragen im Notizen-Feld einen Tracking-Marker (`CalSync/Models/PlaceholderInfo.swift`):

```
[CALSYNC:{"tid":"...","src":"...","scal":"...","hash":"...","sstart":"..."}]
```

Marker, Schlüsselnamen und das Datumsformat von `sstart` (ISO 8601, UTC) nicht ändern. Sonst erkennt die App bestehende Platzhalter in den Kalendern nicht mehr und legt Duplikate an.

Auch der Event-Hash (`CalSync/Services/EventTracker.swift`) sollte stabil bleiben. Eine Änderung erzeugt keine Duplikate, führt aber beim nächsten Sync zu einem Update aller Platzhalter.

## Orientierung

- `ChangeDiffer.swift`: Filterregeln, welche Events synchronisiert werden
- `SyncEngine.swift`: Erstellen, Aktualisieren und Löschen von Platzhaltern
- `SettingsStore.swift`: Einstellungen als UserDefaults-Wrapper
- EventKit-Rohwerte: Availability 0=Busy, 1=Free, 2=Tentative, 3=Unavailable; Participant Status 1=Pending, 2=Accepted, 3=Declined, 4=Tentative
