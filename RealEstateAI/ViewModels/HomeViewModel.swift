import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var tasks: [TaskItem] = MockData.tasks
    @Published var events: [CalendarEvent] = MockData.events
    @Published var properties: [Property] = MockData.properties
    @Published var activeWidgets: [HomeWidget] = HomeWidget.defaultWidgets
    @Published var showCustomize: Bool = false

    // AI Update stats
    let newLeadsContacted: Int = 3
    let activeConversations: Int = 5
    let callsTaken: Int = 3

    var todaysTasks: [TaskItem] {
        tasks.filter { Calendar.current.isDateInToday($0.dueDate) }
            .sorted { task1, task2 in
                if task1.isCompleted != task2.isCompleted {
                    return !task1.isCompleted
                }
                return task1.priority.sortOrder < task2.priority.sortOrder
            }
    }

    var upcomingEvents: [CalendarEvent] {
        events.filter { $0.date > Date() }
            .sorted { $0.date < $1.date }
            .prefix(3)
            .map { $0 }
    }

    var topLeads: [Lead] {
        Array(MockData.leads.sorted { $0.score > $1.score }.prefix(3))
    }

    func toggleTask(_ task: TaskItem) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            withAnimation(.spring(response: 0.3)) {
                tasks[index].isCompleted.toggle()
            }
        }
    }

    func toggleWidget(_ widget: HomeWidget) {
        if let index = activeWidgets.firstIndex(where: { $0.id == widget.id }) {
            activeWidgets[index].isVisible.toggle()
        }
    }

    func moveWidget(from source: IndexSet, to destination: Int) {
        activeWidgets.move(fromOffsets: source, toOffset: destination)
    }
}

struct HomeWidget: Identifiable {
    let id: String
    var name: String
    var iconName: String
    var isVisible: Bool
    var isDefault: Bool

    static let defaultWidgets: [HomeWidget] = [
        HomeWidget(id: "ai_updates", name: "AI Updates", iconName: "sparkles", isVisible: true, isDefault: true),
        HomeWidget(id: "calendar", name: "Calendar", iconName: "calendar", isVisible: true, isDefault: true),
        HomeWidget(id: "tasks", name: "Tasks", iconName: "checklist", isVisible: true, isDefault: true),
        HomeWidget(id: "leads", name: "Top Leads", iconName: "person.2.fill", isVisible: true, isDefault: true),
        HomeWidget(id: "properties", name: "Properties", iconName: "house.fill", isVisible: true, isDefault: true),
        HomeWidget(id: "new_leads", name: "New Leads", iconName: "person.badge.plus", isVisible: false, isDefault: false),
        HomeWidget(id: "market_updates", name: "Market Updates", iconName: "chart.line.uptrend.xyaxis", isVisible: false, isDefault: false),
        HomeWidget(id: "dashboard", name: "Dashboard", iconName: "chart.bar.fill", isVisible: false, isDefault: false),
        HomeWidget(id: "recent_activity", name: "Recent Activity", iconName: "clock.arrow.circlepath", isVisible: false, isDefault: false)
    ]
}

extension TaskItem.Priority {
    var sortOrder: Int {
        switch self {
        case .high: return 0
        case .medium: return 1
        case .low: return 2
        }
    }
}
