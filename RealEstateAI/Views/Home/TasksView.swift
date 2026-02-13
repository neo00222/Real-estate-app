import SwiftUI

struct TasksView: View {
    @EnvironmentObject var homeViewModel: HomeViewModel
    @State private var showAddTask = false

    private var incompleteTasks: [TaskItem] {
        homeViewModel.tasks.filter { !$0.isCompleted }
            .sorted { $0.priority.sortOrder < $1.priority.sortOrder }
    }

    private var completedTasks: [TaskItem] {
        homeViewModel.tasks.filter { $0.isCompleted }
    }

    var body: some View {
        List {
            // Incomplete tasks
            Section {
                if incompleteTasks.isEmpty {
                    HStack {
                        Spacer()
                        VStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 36))
                                .foregroundColor(.scoreGreen)
                            Text("All tasks completed!")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 20)
                        Spacer()
                    }
                } else {
                    ForEach(incompleteTasks) { task in
                        TaskRow(task: task) {
                            homeViewModel.toggleTask(task)
                        }
                    }
                }
            } header: {
                Text("To Do (\(incompleteTasks.count))")
            }

            // Completed tasks
            if !completedTasks.isEmpty {
                Section {
                    ForEach(completedTasks) { task in
                        TaskRow(task: task) {
                            homeViewModel.toggleTask(task)
                        }
                    }
                } header: {
                    Text("Completed (\(completedTasks.count))")
                }
            }
        }
        .navigationTitle("Tasks")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: { showAddTask = true }) {
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(.accentTeal)
                }
            }
        }
        .sheet(isPresented: $showAddTask) {
            AddTaskView()
        }
    }
}

struct TaskRow: View {
    let task: TaskItem
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            // Checkbox
            Button(action: onToggle) {
                ZStack {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(task.isCompleted ? Color.scoreGreen : Color.gray.opacity(0.4), lineWidth: 2)
                        .frame(width: 24, height: 24)

                    if task.isCompleted {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.scoreGreen)
                            .frame(width: 24, height: 24)

                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
            }
            .buttonStyle(PlainButtonStyle())

            // Task info
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .strikethrough(task.isCompleted)
                    .foregroundColor(task.isCompleted ? .secondary : .primary)

                Text(task.taskDescription)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }

            Spacer()

            // Priority indicator
            if !task.isCompleted {
                VStack(spacing: 2) {
                    Image(systemName: task.priority.iconName)
                        .font(.system(size: 16))
                        .foregroundColor(priorityColor(task.priority))

                    Text(task.priority.rawValue)
                        .font(.caption2)
                        .foregroundColor(priorityColor(task.priority))
                }
            }
        }
        .padding(.vertical, 4)
        .animation(.spring(response: 0.3), value: task.isCompleted)
    }

    private func priorityColor(_ priority: TaskItem.Priority) -> Color {
        switch priority {
        case .high: return .scoreRed
        case .medium: return .scoreAmber
        case .low: return .gray
        }
    }
}

struct AddTaskView: View {
    @Environment(\.dismiss) var dismiss
    @State private var title = ""
    @State private var description = ""
    @State private var priority: TaskItem.Priority = .medium
    @State private var dueDate = Date()

    var body: some View {
        NavigationStack {
            Form {
                Section("Task Details") {
                    TextField("Task Title", text: $title)
                    TextField("Description", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section("Priority") {
                    Picker("Priority", selection: $priority) {
                        ForEach(TaskItem.Priority.allCases, id: \.self) { p in
                            Text(p.rawValue).tag(p)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Due Date") {
                    DatePicker("Due", selection: $dueDate, displayedComponents: .date)
                        .tint(.accentTeal)
                }
            }
            .navigationTitle("New Task")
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
