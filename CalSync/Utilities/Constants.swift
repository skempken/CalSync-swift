import Foundation

/// App-wide constants.
enum Constants {
    static let appName = "CalSync"
    static let bundleIdentifier = "com.appschmiede.CalSync"
    static let version = "1.0.0"
    static var defaultPlaceholderTitle: String { String(localized: "Unavailable") }
    static let copyright = "© 2025–2026 Sebastian Kempken"
    static let defaultSyncIntervalMinutes = 15
    static let defaultSyncDaysAhead = 30
    static let minimumCalendarsRequired = 2
}
