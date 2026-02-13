import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var homeViewModel: HomeViewModel
    @EnvironmentObject var leadsViewModel: LeadsViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(homeViewModel.activeWidgets.filter { $0.isVisible }) { widget in
                        widgetView(for: widget)
                    }

                    // Customize button
                    Button(action: { homeViewModel.showCustomize = true }) {
                        HStack {
                            Image(systemName: "slider.horizontal.3")
                                .font(.system(size: 16))
                            Text("Customize Home")
                                .font(.subheadline)
                                .fontWeight(.medium)
                        }
                        .foregroundColor(.accentTeal)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.accentTeal.opacity(0.08))
                        .cornerRadius(12)
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Home")
            .sheet(isPresented: $homeViewModel.showCustomize) {
                CustomizeHomeView()
            }
        }
    }

    @ViewBuilder
    private func widgetView(for widget: HomeWidget) -> some View {
        switch widget.id {
        case "ai_updates":
            AIUpdateBanner()
                .padding(.horizontal)
        case "calendar":
            calendarWidget
                .padding(.horizontal)
        case "tasks":
            tasksWidget
                .padding(.horizontal)
        case "leads":
            leadsWidget
                .padding(.horizontal)
        case "properties":
            propertiesWidget
                .padding(.horizontal)
        case "new_leads":
            newLeadsWidget
                .padding(.horizontal)
        case "market_updates":
            marketUpdatesWidget
                .padding(.horizontal)
        case "dashboard":
            dashboardWidget
                .padding(.horizontal)
        case "recent_activity":
            recentActivityWidget
                .padding(.horizontal)
        default:
            EmptyView()
        }
    }

    // MARK: - Calendar Widget
    private var calendarWidget: some View {
        NavigationLink(destination: CalendarPageView()) {
            SectionCard(title: "Calendar", icon: "calendar", showSeeAll: true) {
                VStack(spacing: 10) {
                    if homeViewModel.upcomingEvents.isEmpty {
                        Text("No upcoming events")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    } else {
                        ForEach(homeViewModel.upcomingEvents) { event in
                            HStack(spacing: 12) {
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(Color.accentTeal)
                                    .frame(width: 4, height: 36)

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(event.title)
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                        .lineLimit(1)

                                    Text(event.timeString)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }

                                Spacer()

                                Image(systemName: event.eventType.iconName)
                                    .font(.system(size: 14))
                                    .foregroundColor(.accentTeal)
                            }
                        }
                    }
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
    }

    // MARK: - Tasks Widget
    private var tasksWidget: some View {
        NavigationLink(destination: TasksView()) {
            SectionCard(title: "Tasks", icon: "checklist", showSeeAll: true) {
                VStack(spacing: 8) {
                    let displayedTasks = Array(homeViewModel.todaysTasks.prefix(3))
                    if displayedTasks.isEmpty {
                        Text("No tasks for today")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    } else {
                        ForEach(displayedTasks) { task in
                            HStack(spacing: 12) {
                                Button(action: { homeViewModel.toggleTask(task) }) {
                                    Image(systemName: task.isCompleted ? "checkmark.square.fill" : "square")
                                        .font(.system(size: 20))
                                        .foregroundColor(task.isCompleted ? .scoreGreen : .gray)
                                }

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(task.title)
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                        .strikethrough(task.isCompleted)
                                        .foregroundColor(task.isCompleted ? .secondary : .primary)
                                        .lineLimit(1)

                                    Text(task.taskDescription)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                        .lineLimit(1)
                                }

                                Spacer()

                                Image(systemName: task.priority.iconName)
                                    .font(.system(size: 14))
                                    .foregroundColor(task.priority == .high ? .scoreRed : task.priority == .medium ? .scoreAmber : .gray)
                            }
                        }
                    }
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
    }

    // MARK: - Leads Widget
    private var leadsWidget: some View {
        SectionCard(title: "Top Leads", icon: "person.2.fill", showSeeAll: true, seeAllAction: {
            appState.selectedTab = 1
        }) {
            VStack(spacing: 10) {
                ForEach(homeViewModel.topLeads) { lead in
                    HStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(Color.accentTeal.opacity(0.15))
                                .frame(width: 36, height: 36)

                            Text(lead.avatarInitials)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.accentTeal)
                        }

                        VStack(alignment: .leading, spacing: 2) {
                            Text(lead.name)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .lineLimit(1)

                            Text(lead.propertyInterest)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(1)
                        }

                        Spacer()

                        ScoreBadge(score: lead.score, size: .small)
                    }
                }
            }
        }
    }

    // MARK: - Properties Widget
    private var propertiesWidget: some View {
        SectionCard(title: "Properties", icon: "house.fill") {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(homeViewModel.properties.prefix(4)) { property in
                        VStack(alignment: .leading, spacing: 6) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.accentTeal.opacity(0.1))
                                    .frame(height: 80)

                                Image(systemName: property.type.iconName)
                                    .font(.system(size: 28))
                                    .foregroundColor(.accentTeal)
                            }

                            Text(property.title)
                                .font(.caption)
                                .fontWeight(.medium)
                                .lineLimit(1)

                            Text(property.formattedPrice)
                                .font(.caption2)
                                .foregroundColor(.accentTeal)
                                .fontWeight(.semibold)

                            Text(property.specs)
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        .frame(width: 140)
                    }
                }
            }
        }
    }

    // MARK: - Optional Widgets
    private var newLeadsWidget: some View {
        SectionCard(title: "New Leads", icon: "person.badge.plus") {
            VStack(spacing: 8) {
                ForEach(MockData.leads.sorted { $0.lastContactDate > $1.lastContactDate }.prefix(3)) { lead in
                    HStack {
                        Text(lead.name)
                            .font(.subheadline)
                        Spacer()
                        Text(lead.timeAgoString)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
    }

    private var marketUpdatesWidget: some View {
        SectionCard(title: "Market Updates", icon: "chart.line.uptrend.xyaxis") {
            VStack(alignment: .leading, spacing: 8) {
                Text("South Florida Market is trending up 3.2% this month")
                    .font(.subheadline)
                Text("Average days on market: 42 days")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }

    private var dashboardWidget: some View {
        SectionCard(title: "Dashboard", icon: "chart.bar.fill") {
            HStack(spacing: 20) {
                DashboardStat(value: "12", label: "Total Leads")
                DashboardStat(value: "$8.2M", label: "Pipeline")
                DashboardStat(value: "4", label: "Hot Leads")
            }
        }
    }

    private var recentActivityWidget: some View {
        SectionCard(title: "Recent Activity", icon: "clock.arrow.circlepath") {
            VStack(alignment: .leading, spacing: 8) {
                ActivityRow(text: "Sarah Johnson messaged via WhatsApp", time: "35m ago")
                ActivityRow(text: "Patricia Hughes called", time: "1h ago")
                ActivityRow(text: "Michael Chen viewed listing", time: "2h ago")
            }
        }
    }
}

struct DashboardStat: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.accentTeal)
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

struct ActivityRow: View {
    let text: String
    let time: String

    var body: some View {
        HStack {
            Circle()
                .fill(Color.accentTeal)
                .frame(width: 6, height: 6)
            Text(text)
                .font(.caption)
                .lineLimit(1)
            Spacer()
            Text(time)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
    }
}
