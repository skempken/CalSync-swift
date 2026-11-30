import SwiftUI

/// Main settings window with tabs.
struct SettingsWindow: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        TabView {
            GeneralSettingsView()
                .tabItem {
                    Label("General", systemImage: "gear")
                }

            CalendarsSettingsView()
                .tabItem {
                    Label("Calendars", systemImage: "calendar")
                }

            RulesSettingsView()
                .tabItem {
                    Label("Rules", systemImage: "line.3.horizontal.decrease.circle")
                }

            AboutView()
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }
        }
        .environmentObject(appState.settingsStore)
        .frame(width: 480, height: 440)
    }
}

#Preview {
    SettingsWindow()
        .environmentObject(AppState())
}
