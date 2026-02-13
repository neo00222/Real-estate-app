import SwiftUI

struct ProfileSetupView: View {
    @ObservedObject var viewModel: OnboardingViewModel
    @FocusState private var focusedField: Field?

    enum Field: Hashable {
        case name, age, location, company
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // Header
                VStack(spacing: 8) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 56))
                        .foregroundColor(.accentTeal)

                    Text("Let's set up your profile")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("This helps your AI assistant match your style")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 24)

                // Form fields
                VStack(spacing: 20) {
                    OnboardingTextField(
                        title: "Full Name",
                        placeholder: "Enter your name",
                        text: $viewModel.name,
                        icon: "person.fill"
                    )
                    .focused($focusedField, equals: .name)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .age }

                    OnboardingTextField(
                        title: "Age",
                        placeholder: "Enter your age",
                        text: $viewModel.age,
                        icon: "calendar",
                        keyboardType: .numberPad
                    )
                    .focused($focusedField, equals: .age)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .location }

                    OnboardingTextField(
                        title: "Location",
                        placeholder: "City, State",
                        text: $viewModel.location,
                        icon: "mappin.and.ellipse"
                    )
                    .focused($focusedField, equals: .location)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .company }

                    OnboardingTextField(
                        title: "Company Name",
                        placeholder: "Your brokerage or company",
                        text: $viewModel.companyName,
                        icon: "building.2.fill"
                    )
                    .focused($focusedField, equals: .company)
                    .submitLabel(.done)
                    .onSubmit { focusedField = nil }
                }
                .padding(.horizontal, 24)

                Spacer(minLength: 20)

                // Continue button
                Button(action: { viewModel.nextStep() }) {
                    Text("Continue")
                        .primaryButtonStyle()
                }
                .disabled(!viewModel.canProceedFromProfile)
                .opacity(viewModel.canProceedFromProfile ? 1.0 : 0.5)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
        .scrollDismissesKeyboard(.interactively)
    }
}

struct OnboardingTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var icon: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.secondary)

            HStack(spacing: 12) {
                Image(systemName: icon)
                    .foregroundColor(.accentTeal)
                    .frame(width: 20)

                TextField(placeholder, text: $text)
                    .keyboardType(keyboardType)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
    }
}
