import SwiftUI

struct ProfileSettingsView: View {
    @EnvironmentObject var appState: AppState
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var phone: String = ""
    @State private var company: String = ""
    @State private var location: String = ""

    var body: some View {
        Form {
            // Photo section
            Section {
                HStack {
                    Spacer()
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [.accentTeal, .accentTeal.opacity(0.6)]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 80, height: 80)

                            Image(systemName: "camera.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.white)
                        }

                        Button("Change Photo") {}
                            .font(.subheadline)
                            .foregroundColor(.accentTeal)
                    }
                    Spacer()
                }
                .listRowBackground(Color.clear)
            }

            Section("Personal Information") {
                HStack {
                    Text("Name")
                        .foregroundColor(.secondary)
                    Spacer()
                    TextField("Full Name", text: $name)
                        .multilineTextAlignment(.trailing)
                }

                HStack {
                    Text("Email")
                        .foregroundColor(.secondary)
                    Spacer()
                    TextField("Email", text: $email)
                        .multilineTextAlignment(.trailing)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                }

                HStack {
                    Text("Phone")
                        .foregroundColor(.secondary)
                    Spacer()
                    TextField("Phone Number", text: $phone)
                        .multilineTextAlignment(.trailing)
                        .keyboardType(.phonePad)
                }
            }

            Section("Business Information") {
                HStack {
                    Text("Company")
                        .foregroundColor(.secondary)
                    Spacer()
                    TextField("Company Name", text: $company)
                        .multilineTextAlignment(.trailing)
                }

                HStack {
                    Text("Location")
                        .foregroundColor(.secondary)
                    Spacer()
                    TextField("City, State", text: $location)
                        .multilineTextAlignment(.trailing)
                }
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            name = appState.agent.name
            email = appState.agent.email
            phone = appState.agent.phone
            company = appState.agent.companyName
            location = appState.agent.location
        }
    }
}
