import SwiftUI

struct MoreView: View {
    @EnvironmentObject var appState: AppState
    @State private var showResetAlert = false

    var body: some View {
        NavigationStack {
            List {
                // Profile section
                Section {
                    NavigationLink(destination: ProfileSettingsView()) {
                        HStack(spacing: 14) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [.accentTeal, .accentTeal.opacity(0.6)]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 56, height: 56)

                                Text(appState.agent.name.isEmpty ? "RE" : String(appState.agent.name.prefix(2)).uppercased())
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.white)
                            }

                            VStack(alignment: .leading, spacing: 2) {
                                Text(appState.agent.name.isEmpty ? "Agent Name" : appState.agent.name)
                                    .font(.headline)

                                Text(appState.agent.companyName.isEmpty ? "Company" : appState.agent.companyName)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }

                // AI & Automation
                Section("AI & Automation") {
                    NavigationLink(destination: AISettingsView()) {
                        SettingsRow(icon: "sparkles", title: "AI Settings", color: .accentTeal)
                    }

                    NavigationLink(destination: CallAutomationSettingsView()) {
                        SettingsRow(icon: "phone.arrow.up.right", title: "Call Automation", color: .scoreGreen)
                    }
                }

                // Integrations
                Section("Connections") {
                    NavigationLink(destination: IntegrationSettingsView()) {
                        SettingsRow(icon: "link", title: "Integrations", color: .primaryBlue)
                    }
                }

                // Notifications
                Section("Preferences") {
                    NavigationLink(destination: NotificationSettingsView()) {
                        SettingsRow(icon: "bell.fill", title: "Notifications", color: .scoreAmber)
                    }

                    NavigationLink(destination: AppearanceSettingsView()) {
                        SettingsRow(icon: "paintbrush.fill", title: "Appearance", color: .purple)
                    }
                }

                // Support
                Section("Support") {
                    NavigationLink(destination: HelpSupportView()) {
                        SettingsRow(icon: "questionmark.circle.fill", title: "Help & Support", color: .blue)
                    }

                    NavigationLink(destination: PrivacyPolicyView()) {
                        SettingsRow(icon: "lock.shield.fill", title: "Privacy Policy", color: .gray)
                    }

                    NavigationLink(destination: TermsView()) {
                        SettingsRow(icon: "doc.text.fill", title: "Terms of Service", color: .gray)
                    }
                }

                // Sign Out
                Section {
                    Button(action: { showResetAlert = true }) {
                        HStack {
                            Spacer()
                            Text("Sign Out")
                                .foregroundColor(.red)
                                .fontWeight(.medium)
                            Spacer()
                        }
                    }
                }

                // Version
                Section {
                    HStack {
                        Spacer()
                        Text("RealEstateAI v1.0.0")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                    .listRowBackground(Color.clear)
                }
            }
            .navigationTitle("More")
            .alert("Sign Out", isPresented: $showResetAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Sign Out", role: .destructive) {
                    appState.resetOnboarding()
                }
            } message: {
                Text("Are you sure you want to sign out? This will reset the app to the onboarding screen.")
            }
        }
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(color.opacity(0.15))
                    .frame(width: 32, height: 32)

                Image(systemName: icon)
                    .font(.system(size: 14))
                    .foregroundColor(color)
            }

            Text(title)
                .font(.body)
        }
    }
}
