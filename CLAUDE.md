# CalSync

Native macOS-Menubar-App (SwiftUI, MVVM mit Services), die Platzhalter-Termine zwischen mehreren Apple-Kalendern synchronisiert. Portiert von einer Python-CLI unter `~/Projects/Personal/Python/CalSync/`. Beide Implementierungen können auf denselben Kalendern arbeiten, daher müssen gespeicherte Formate kompatibel bleiben.

Swift 6.0, macOS 15.0+, nur arm64, ohne Sandbox und ohne App-Store-Signing (lokale Nutzung).

## Build und Verifikation

Das Xcode-Projekt wird aus `project.yml` generiert. Nach dem Anlegen, Verschieben oder Löschen von Dateien `xcodegen generate` ausführen; `CalSync.xcodeproj` nicht von Hand bearbeiten.

```bash
xcodegen generate
xcodebuild -project CalSync.xcodeproj -scheme CalSync -configuration Debug build
```

Es gibt keine Tests. Ein erfolgreicher Debug-Build ist die einzige automatische Prüfung; Verhalten gegenüber echten Kalendern lässt sich nur manuell in der laufenden App prüfen.

## Kompatibilität mit der Python-Version

Placeholder tragen im Notizen-Feld einen Tracking-Marker (`CalSync/Models/PlaceholderInfo.swift`):

```
[CALSYNC:{"tid":"...","src":"...","scal":"...","hash":"...","sstart":"..."}]
```

Format und Schlüsselnamen nicht ändern. Sonst erkennt die jeweils andere Implementierung bestehende Platzhalter nicht mehr und legt Duplikate an.

Der Event-Hash (`CalSync/Services/EventTracker.swift`) muss bytegleich zu `src/calsync/sync/tracker.py` sein: `json.dumps(data, sort_keys=True)` über `all_day`, `availability`, `end`, `participant_status`, `start`, davon SHA256, erste 16 Hex-Zeichen. Pythons Standard-Separatoren (`", "` und `": "`) gehören dazu. Bei Änderungen am Hash immer gegen das Python-Original abgleichen.

## Orientierung

- `ChangeDiffer.swift`: Filterregeln, welche Events synchronisiert werden
- `SyncEngine.swift`: Erstellen, Aktualisieren und Löschen von Platzhaltern
- `SettingsStore.swift`: Einstellungen als UserDefaults-Wrapper
- EventKit-Rohwerte: Availability 0=Busy, 1=Free, 2=Tentative, 3=Unavailable; Participant Status 1=Pending, 2=Accepted, 3=Declined, 4=Tentative
