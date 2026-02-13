import SwiftUI

struct IntegrationSetupView: View {
    @ObservedObject var viewModel: OnboardingViewModel
    let onComplete: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // Header
                VStack(spacing: 8) {
                    Image(systemName: "link.circle.fill")
                        .font(.system(size: 56))
                        .foregroundColor(.accentTeal)

                    Text("Connect your apps")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Integrate with your existing tools to unlock full automation")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 24)

                // Integration cards
                VStack(spacing: 12) {
                    ForEach(viewModel.connectedApps) { app in
                        IntegrationCard(app: app) {
                            viewModel.toggleApp(app)
                        }
                    }
                }
                .padding(.horizontal, 24)

                // Info
                VStack(spacing: 8) {
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.shield.fill")
                            .foregroundColor(.accentTeal)
                        Text("Your data is encrypted and secure")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    HStack(spacing: 8) {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.accentTeal)
                        Text("You can connect more apps later in Settings")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                Spacer(minLength: 20)

                // Complete Setup button
                Button(action: onComplete) {
                    Text("Complete Setup")
                        .primaryButtonStyle()
                }
                .padding(.horizontal, 24)

                Button(action: onComplete) {
                    Text("Skip for now")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

struct IntegrationCard: View {
    let app: Agent.ConnectedApp
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(app.isConnected ? Color.accentTeal.opacity(0.15) : Color(.systemGray6))
                    .frame(width: 48, height: 48)

                Image(systemName: app.iconName)
                    .font(.system(size: 22))
                    .foregroundColor(app.isConnected ? .accentTeal : .gray)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(app.name)
                    .font(.headline)

                Text(app.isConnected ? "Connected" : "Tap to connect")
                    .font(.caption)
                    .foregroundColor(app.isConnected ? .accentTeal : .secondary)
            }

            Spacer()

            Button(action: onToggle) {
                Text(app.isConnected ? "Disconnect" : "Connect")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(app.isConnected ? .red : .white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(app.isConnected ? Color.red.opacity(0.1) : Color.accentTeal)
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(Color.cardBackground)
        .cornerRadius(12)
        .animation(.easeInOut(duration: 0.2), value: app.isConnected)
    }
}
