import SwiftUI

struct CustomizeHomeView: View {
    @EnvironmentObject var homeViewModel: HomeViewModel
    @Environment(\.dismiss) var dismiss

    private var visibleWidgets: [HomeWidget] {
        homeViewModel.activeWidgets.filter { $0.isVisible }
    }

    private var hiddenWidgets: [HomeWidget] {
        homeViewModel.activeWidgets.filter { !$0.isVisible }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("Drag to reorder, toggle to show/hide widgets on your home screen.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .listRowBackground(Color.clear)
                }

                Section("Active Widgets") {
                    ForEach(visibleWidgets) { widget in
                        WidgetToggleRow(widget: widget) {
                            homeViewModel.toggleWidget(widget)
                        }
                    }
                    .onMove { source, destination in
                        homeViewModel.moveWidget(from: source, to: destination)
                    }
                }

                if !hiddenWidgets.isEmpty {
                    Section("Available Widgets") {
                        ForEach(hiddenWidgets) { widget in
                            WidgetToggleRow(widget: widget) {
                                homeViewModel.toggleWidget(widget)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Customize Home")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .fontWeight(.semibold)
                        .foregroundColor(.accentTeal)
                }

                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                        .foregroundColor(.accentTeal)
                }
            }
        }
    }
}

struct WidgetToggleRow: View {
    let widget: HomeWidget
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: widget.iconName)
                .font(.system(size: 18))
                .foregroundColor(widget.isVisible ? .accentTeal : .gray)
                .frame(width: 28)

            Text(widget.name)
                .font(.body)

            Spacer()

            Toggle("", isOn: Binding(
                get: { widget.isVisible },
                set: { _ in onToggle() }
            ))
            .tint(.accentTeal)
            .labelsHidden()
        }
    }
}
