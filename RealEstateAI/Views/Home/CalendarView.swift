import SwiftUI

struct CalendarPageView: View {
    @EnvironmentObject var homeViewModel: HomeViewModel
    @State private var selectedDate = Date()
    @State private var showAddEvent = false

    private var eventsForSelectedDate: [CalendarEvent] {
        homeViewModel.events.filter { event in
            Calendar.current.isDate(event.date, inSameDayAs: selectedDate)
        }.sorted { $0.date < $1.date }
    }

    var body: some View {
        VStack(spacing: 0) {
            // Calendar
            DatePicker(
                "Select Date",
                selection: $selectedDate,
                displayedComponents: .date
            )
            .datePickerStyle(.graphical)
            .tint(.accentTeal)
            .padding(.horizontal)

            Divider()

            // Events for selected date
            ScrollView {
                LazyVStack(spacing: 12) {
                    if eventsForSelectedDate.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "calendar.badge.plus")
                                .font(.system(size: 40))
                                .foregroundColor(.gray.opacity(0.5))

                            Text("No events for this day")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 40)
                    } else {
                        ForEach(eventsForSelectedDate) { event in
                            CalendarEventRow(event: event)
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Calendar")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: { showAddEvent = true }) {
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(.accentTeal)
                }
            }
        }
        .sheet(isPresented: $showAddEvent) {
            AddEventView()
        }
    }
}

struct CalendarEventRow: View {
    let event: CalendarEvent

    var body: some View {
        HStack(spacing: 14) {
            // Time indicator
            VStack(spacing: 2) {
                Text(event.timeString)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.accentTeal)
            }
            .frame(width: 50)

            // Color bar
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.accentTeal)
                .frame(width: 4)

            // Event details
            VStack(alignment: .leading, spacing: 4) {
                Text(event.title)
                    .font(.subheadline)
                    .fontWeight(.medium)

                if let location = event.location {
                    HStack(spacing: 4) {
                        Image(systemName: "mappin")
                            .font(.caption2)
                        Text(location)
                            .font(.caption)
                    }
                    .foregroundColor(.secondary)
                }

                HStack(spacing: 4) {
                    Image(systemName: event.eventType.iconName)
                        .font(.caption2)
                    Text(event.eventType.rawValue)
                        .font(.caption)
                }
                .foregroundColor(.accentTeal)
            }

            Spacer()
        }
        .padding()
        .background(Color.cardBackground)
        .cornerRadius(12)
    }
}

struct AddEventView: View {
    @Environment(\.dismiss) var dismiss
    @State private var title = ""
    @State private var date = Date()
    @State private var location = ""
    @State private var eventType: CalendarEvent.EventType = .meeting

    var body: some View {
        NavigationStack {
            Form {
                Section("Event Details") {
                    TextField("Event Title", text: $title)
                    DatePicker("Date & Time", selection: $date)
                        .tint(.accentTeal)
                    TextField("Location (optional)", text: $location)
                }

                Section("Event Type") {
                    Picker("Type", selection: $eventType) {
                        ForEach(CalendarEvent.EventType.allCases, id: \.self) { type in
                            Label(type.rawValue, systemImage: type.iconName)
                                .tag(type)
                        }
                    }
                }
            }
            .navigationTitle("New Event")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(.secondary)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") { dismiss() }
                        .fontWeight(.semibold)
                        .foregroundColor(.accentTeal)
                        .disabled(title.isEmpty)
                }
            }
        }
    }
}
