import SwiftUI

struct FeatureSelectionView: View {
    @ObservedObject var viewModel: OnboardingViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // Header
                VStack(spacing: 8) {
                    Image(systemName: "gearshape.2.fill")
                        .font(.system(size: 56))
                        .foregroundColor(.accentTeal)

                    Text("Choose your automation")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Select which features you'd like to enable")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 24)

                // Feature cards
                VStack(spacing: 16) {
                    FeatureToggleCard(
                        icon: "message.fill",
                        title: "Chat Automation",
                        description: "AI will handle initial conversations with leads via WhatsApp and Messages. It asks qualifying questions, gathers information, and scores leads automatically.",
                        isEnabled: $viewModel.chatAutomation
                    )

                    FeatureToggleCard(
                        icon: "phone.fill",
                        title: "Call Automation",
                        description: "When you're away, AI answers calls using your voice style. It gathers lead information and qualifies callers, so you never miss an opportunity.",
                        isEnabled: $viewModel.callAutomation
                    )
                }
                .padding(.horizontal, 24)

                // Info note
                HStack(spacing: 12) {
                    Image(systemName: "info.circle.fill")
                        .foregroundColor(.accentTeal)

                    Text("You can always change these settings later in the app.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal, 24)

                Spacer(minLength: 20)

                // Continue button
                Button(action: { viewModel.nextStep() }) {
                    Text("Continue")
                        .primaryButtonStyle()
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
    }
}

struct FeatureToggleCard: View {
    let icon: String
    let title: String
    let description: String
    @Binding var isEnabled: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(isEnabled ? Color.accentTeal.opacity(0.15) : Color.gray.opacity(0.1))
                        .frame(width: 44, height: 44)

                    Image(systemName: icon)
                        .font(.system(size: 20))
                        .foregroundColor(isEnabled ? .accentTeal : .gray)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.headline)

                    Text(isEnabled ? "Enabled" : "Disabled")
                        .font(.caption)
                        .foregroundColor(isEnabled ? .accentTeal : .secondary)
                }

                Spacer()

                Toggle("", isOn: $isEnabled)
                    .tint(.accentTeal)
                    .labelsHidden()
            }

            Text(description)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(isEnabled ? Color.accentTeal.opacity(0.3) : Color.clear, lineWidth: 1.5)
        )
        .animation(.easeInOut(duration: 0.2), value: isEnabled)
    }
}
