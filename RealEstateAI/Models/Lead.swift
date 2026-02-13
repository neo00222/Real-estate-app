import Foundation

struct Lead: Identifiable, Hashable {
    let id: UUID
    var name: String
    var phone: String
    var email: String
    var score: Int
    var propertyInterest: String
    var notes: String
    var lastContactDate: Date
    var source: LeadSource
    var aiSummary: String
    var conversations: [ChatMessage]

    var avatarInitials: String {
        let parts = name.split(separator: " ")
        if parts.count >= 2 {
            return String(parts[0].prefix(1)) + String(parts[1].prefix(1))
        }
        return String(name.prefix(2)).uppercased()
    }

    var scoreCategory: ScoreCategory {
        if score >= 70 { return .hot }
        else if score >= 40 { return .warm }
        else { return .cold }
    }

    var timeAgoString: String {
        let interval = Date().timeIntervalSince(lastContactDate)
        let minutes = Int(interval / 60)
        let hours = Int(interval / 3600)
        let days = Int(interval / 86400)

        if minutes < 60 { return "\(minutes)m ago" }
        else if hours < 24 { return "\(hours)h ago" }
        else { return "\(days)d ago" }
    }

    enum ScoreCategory: String {
        case hot = "Hot"
        case warm = "Warm"
        case cold = "Cold"
    }

    enum LeadSource: String, CaseIterable, Codable, Hashable {
        case whatsapp = "WhatsApp"
        case messages = "Messages"
        case phone = "Phone"
        case crm = "CRM"
        case website = "Website"

        var iconName: String {
            switch self {
            case .whatsapp: return "message.fill"
            case .messages: return "bubble.left.fill"
            case .phone: return "phone.fill"
            case .crm: return "building.2.fill"
            case .website: return "globe"
            }
        }
    }

    static func == (lhs: Lead, rhs: Lead) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
