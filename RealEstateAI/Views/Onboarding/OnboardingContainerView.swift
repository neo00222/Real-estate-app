import SwiftUI

struct OnboardingContainerView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = OnboardingViewModel()

    var body: some View {
        VStack(spacing: 0) {
            // Progress bar
            if viewModel.currentStep != .welcome {
                VStack(spacing: 8) {
                    HStack {
                        if viewModel.currentStep.rawValue > 1 {
                            Button(action: { viewModel.previousStep() }) {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.primaryBlue)
                            }
                        }

                        Spacer()

                        Text("Step \(viewModel.currentStep.rawValue) of \(OnboardingViewModel.OnboardingStep.allCases.count - 1)")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        Spacer()

                        // Invisible spacer for alignment
                        if viewModel.currentStep.rawValue > 1 {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                                .opacity(0)
                        }
                    }

                    ProgressView(value: viewModel.currentStep.progress)
                        .tint(.accentTeal)
                }
                .padding(.horizontal)
                .padding(.top, 8)
            }

            // Content
            TabView(selection: $viewModel.currentStep) {
                WelcomeView(viewModel: viewModel)
                    .tag(OnboardingViewModel.OnboardingStep.welcome)

                ProfileSetupView(viewModel: viewModel)
                    .tag(OnboardingViewModel.OnboardingStep.profileSetup)

                FeatureSelectionView(viewModel: viewModel)
                    .tag(OnboardingViewModel.OnboardingStep.featureSelection)

                AIPracticeView(viewModel: viewModel)
                    .tag(OnboardingViewModel.OnboardingStep.aiPractice)

                IntegrationSetupView(viewModel: viewModel) {
                    let agent = viewModel.buildAgent()
                    appState.completeOnboarding(agent: agent)
                }
                .tag(OnboardingViewModel.OnboardingStep.integrationSetup)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut, value: viewModel.currentStep)
        }
    }
}
