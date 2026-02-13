import Foundation

struct CalendarEvent: Identifiable {
    let id: UUID
    var title: String
    var date: Date
    var endDate: Date?
    var location: String?
    var notes: String?
    var eventType: EventType
    var leadName: String?

    var timeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }

    enum EventType: String, CaseIterable {
        case viewing = "Viewing"
        case meeting = "Meeting"
        case openHouse = "Open House"
        case followUp = "Follow Up"
        case closing = "Closing"
        case other = "Other"

        var iconName: String {
            switch self {
            case .viewing: return "eye.fill"
            case .meeting: return "person.2.fill"
            case .openHouse: return "house.fill"
            case .followUp: return "arrow.uturn.left.circle.fill"
            case .closing: return "checkmark.seal.fill"
            case .other: return "calendar"
            }
        }
    }
}
