import SwiftUI
import ServiceManagement

/// General settings view.
struct GeneralSettingsView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var settingsStore: SettingsStore

    var body: some View {
        Form {
            Section {
                TextField("Title", text: $settingsStore.placeholderTitle)
            } header: {
                Text("Placeholder")
            }

            Section {
                Picker("Interval", selection: $settingsStore.syncIntervalMinutes) {
                    ForEach(SyncInterval.allCases) { interval in
                        Text(interval.displayName).tag(interval.rawValue)
                    }
                }
                .onChange(of: settingsStore.syncIntervalMinutes) { _, _ in
                    appState.backgroundSyncService.reschedule()
                }

                Stepper(value: $settingsStore.syncDaysAhead, in: 7...90) {
                    LabeledContent("Days ahead", value: "\(settingsStore.syncDaysAhead)")
                }
            } header: {
                Text("Sync")
            }

            Section {
                Toggle("Launch at login", isOn: $settingsStore.launchAtLogin)
                    .onChange(of: settingsStore.launchAtLogin) { _, newValue in
                        setLaunchAtLogin(enabled: newValue)
                    }
            } header: {
                Text("Startup")
            }
        }
        .formStyle(.grouped)
    }

    /// Set launch at login using ServiceManagement.
    private func setLaunchAtLogin(enabled: Bool) {
        do {
            if enabled {
                try SMAppService.mainApp.register()
            } else {
                try SMAppService.mainApp.unregister()
            }
        } catch {
            print("Failed to set launch at login: \(error)")
        }
    }
}

#Preview {
    GeneralSettingsView()
        .environmentObject(AppState())
        .environmentObject(SettingsStore())
}
