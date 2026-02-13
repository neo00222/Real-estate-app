import SwiftUI

struct NotificationSettingsView: View {
    @State private var pushEnabled = true
    @State private var newLeadAlerts = true
    @State private var messageAlerts = true
    @State private var callAlerts = true
    @State private var taskReminders = true
    @State private var dailySummary = true
    @State private var marketUpdates = false
    @State private var quietHoursEnabled = false
    @State private var quietStart = Calendar.current.date(from: DateComponents(hour: 22, minute: 0)) ?? Date()
    @State private var quietEnd = Calendar.current.date(from: DateComponents(hour: 7, minute: 0)) ?? Date()

    var body: some View {
        Form {
            Section {
                Toggle(isOn: $pushEnabled) {
                    SettingsRow(icon: "bell.fill", title: "Push Notifications", color: .scoreAmber)
                }
                .tint(.accentTeal)
            }

            if pushEnabled {
                Section("Lead Alerts") {
                    Toggle("New Lead Notifications", isOn: $newLeadAlerts)
                    Toggle("Message Alerts", isOn: $messageAlerts)
                    Toggle("Call Alerts", isOn: $callAlerts)
                }
                .tint(.accentTeal)

                Section("Reminders") {
                    Toggle("Task Reminders", isOn: $taskReminders)
                    Toggle("Daily Summary", isOn: $dailySummary)
                    Toggle("Market Updates", isOn: $marketUpdates)
                }
                .tint(.accentTeal)

                Section("Quiet Hours") {
                    Toggle("Enable Quiet Hours", isOn: $quietHoursEnabled)
                        .tint(.accentTeal)

                    if quietHoursEnabled {
                        DatePicker("Start", selection: $quietStart, displayedComponents: .hourAndMinute)
                        DatePicker("End", selection: $quietEnd, displayedComponents: .hourAndMinute)
                    }
                }
            }
        }
        .navigationTitle("Notifications")
        .navigationBarTitleDisplayMode(.inline)
    }
}
