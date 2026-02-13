import Foundation

struct TaskItem: Identifiable {
    let id: UUID
    var title: String
    var taskDescription: String
    var isCompleted: Bool
    var dueDate: Date
    var priority: Priority

    enum Priority: String, CaseIterable {
        case high = "High"
        case medium = "Medium"
        case low = "Low"

        var iconName: String {
            switch self {
            case .high: return "exclamationmark.circle.fill"
            case .medium: return "minus.circle.fill"
            case .low: return "arrow.down.circle.fill"
            }
        }
    }
}
