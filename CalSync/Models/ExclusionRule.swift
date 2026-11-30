import Foundation

/// A rule that excludes matching source events from sync.
///
/// Matching is a case-insensitive "contains" check on the chosen field.
struct ExclusionRule: Codable, Identifiable, Equatable {
    enum Field: String, Codable, CaseIterable, Identifiable {
        case organizer
        case title
        case attendees

        var id: String { rawValue }

        var displayName: String {
            switch self {
            case .organizer: return String(localized: "Organizer")
            case .title: return String(localized: "Subject")
            case .attendees: return String(localized: "Attendees")
            }
        }
    }

    var id = UUID()
    var field: Field = .organizer
    var text: String = ""

    /// Check whether the rule matches an event. Empty rules never match.
    func matches(_ event: CalendarEvent) -> Bool {
        let needle = text.trimmingCharacters(in: .whitespaces)
        guard !needle.isEmpty else { return false }

        let haystack: [String]
        switch field {
        case .organizer: haystack = event.organizer.map { [$0] } ?? []
        case .title: haystack = [event.title]
        case .attendees: haystack = event.attendees
        }
        return haystack.contains { $0.localizedCaseInsensitiveContains(needle) }
    }
}
