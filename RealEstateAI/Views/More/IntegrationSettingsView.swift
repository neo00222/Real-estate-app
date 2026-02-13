import SwiftUI

struct IntegrationSettingsView: View {
    @EnvironmentObject var appState: AppState
    @State private var apps: [Agent.ConnectedApp] = Agent.ConnectedApp.availableApps

    var body: some View {
        List {
            Section {
                Text("Connect your apps to enable AI automation across all your communication channels.")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .listRowBackground(Color.clear)
            }

            Section("Connected Apps") {
                ForEach(apps.filter { $0.isConnected }) { app in
                    IntegrationSettingsRow(app: app) {
                        toggleApp(app)
                    }
                }

                if apps.filter({ $0.isConnected }).isEmpty {
                    Text("No apps connected yet")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            Section("Available Apps") {
                ForEach(apps.filter { !$0.isConnected }) { app in
                    IntegrationSettingsRow(app: app) {
                        toggleApp(app)
                    }
                }

                if apps.filter({ !$0.isConnected }).isEmpty {
                    Text("All apps connected!")
                        .font(.subheadline)
                        .foregroundColor(.scoreGreen)
                }
            }

            Section("CRM Integration") {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "building.2.fill")
                            .foregroundColor(.accentTeal)
                        Text("Connect your CRM")
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }

                    Text("Sync your existing CRM data to automatically combine all lead information into unified profiles.")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Button(action: {}) {
                        Text("Set Up CRM Sync")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.accentTeal)
                            .cornerRadius(8)
                    }
                    .padding(.top, 4)
                }
                .padding(.vertical, 4)
            }
        }
        .navigationTitle("Integrations")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            apps = appState.agent.connectedApps.isEmpty ? Agent.ConnectedApp.availableApps : appState.agent.connectedApps
        }
    }

    private func toggleApp(_ app: Agent.ConnectedApp) {
        if let index = apps.firstIndex(where: { $0.id == app.id }) {
            withAnimation {
                apps[index].isConnected.toggle()
            }
        }
    }
}

struct IntegrationSettingsRow: View {
    let app: Agent.ConnectedApp
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(app.isConnected ? Color.accentTeal.opacity(0.15) : Color(.systemGray6))
                    .frame(width: 40, height: 40)

                Image(systemName: app.iconName)
                    .font(.system(size: 18))
                    .foregroundColor(app.isConnected ? .accentTeal : .gray)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(app.name)
                    .font(.subheadline)
                    .fontWeight(.medium)

                Text(app.isConnected ? "Connected" : "Not connected")
                    .font(.caption)
                    .foregroundColor(app.isConnected ? .scoreGreen : .secondary)
            }

            Spacer()

            Button(action: onToggle) {
                Text(app.isConnected ? "Disconnect" : "Connect")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(app.isConnected ? .red : .accentTeal)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(app.isConnected ? Color.red.opacity(0.1) : Color.accentTeal.opacity(0.1))
                    .cornerRadius(6)
            }
        }
    }
}
