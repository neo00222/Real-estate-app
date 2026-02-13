import SwiftUI

struct WelcomeView: View {
    @ObservedObject var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Logo and branding
            VStack(spacing: 24) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [.accentTeal, .accentTeal.opacity(0.6)]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 120, height: 120)

                    Image(systemName: "building.2.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.white)
                }

                VStack(spacing: 12) {
                    Text("RealEstateAI")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundColor(.primaryBlue)

                    Text("Your AI-Powered Real Estate Assistant")
                        .font(.title3)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
            }

            Spacer()

            // Feature highlights
            VStack(spacing: 16) {
                FeatureHighlight(
                    icon: "message.fill",
                    title: "Smart Automation",
                    description: "AI handles initial client contact via WhatsApp, Messages & calls"
                )

                FeatureHighlight(
                    icon: "person.2.fill",
                    title: "Lead Intelligence",
                    description: "Automatically score and qualify leads on a 1-100 scale"
                )

                FeatureHighlight(
                    icon: "sparkles",
                    title: "AI Assistant",
                    description: "Get instant insights and strategy tips for every lead"
                )
            }
            .padding(.horizontal, 24)

            Spacer()

            // Get Started button
            Button(action: { viewModel.nextStep() }) {
                Text("Get Started")
                    .primaryButtonStyle()
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
        }
    }
}

struct FeatureHighlight: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.accentTeal.opacity(0.1))
                    .frame(width: 44, height: 44)

                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(.accentTeal)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
    }
}
