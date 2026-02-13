import SwiftUI

struct AISettingsView: View {
    @State private var voiceStyle: VoiceStyle = .professional
    @State private var responseTone: ResponseTone = .friendly
    @State private var autoQualify = true
    @State private var autoScore = true
    @State private var autoFollowUp = true
    @State private var responseSpeed: Double = 2.0
    @State private var greetingMessage = "Hi! Thanks for reaching out. I'd love to help you find your perfect property. What are you looking for?"

    enum VoiceStyle: String, CaseIterable {
        case professional = "Professional"
        case casual = "Casual"
        case friendly = "Friendly"
        case formal = "Formal"
    }

    enum ResponseTone: String, CaseIterable {
        case friendly = "Friendly & Warm"
        case direct = "Direct & Efficient"
        case consultative = "Consultative"
        case enthusiastic = "Enthusiastic"
    }

    var body: some View {
        Form {
            Section("Communication Style") {
                Picker("Voice Style", selection: $voiceStyle) {
                    ForEach(VoiceStyle.allCases, id: \.self) { style in
                        Text(style.rawValue).tag(style)
                    }
                }

                Picker("Response Tone", selection: $responseTone) {
                    ForEach(ResponseTone.allCases, id: \.self) { tone in
                        Text(tone.rawValue).tag(tone)
                    }
                }
            }

            Section("Greeting Message") {
                TextEditor(text: $greetingMessage)
                    .frame(minHeight: 80)
                    .font(.subheadline)

                Text("This message is sent when AI first contacts a new lead.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Section("Automation Features") {
                Toggle("Auto-Qualify Leads", isOn: $autoQualify)
                Toggle("Auto-Score Leads", isOn: $autoScore)
                Toggle("Auto Follow-Up", isOn: $autoFollowUp)
            }
            .tint(.accentTeal)

            Section("Response Speed") {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Delay before responding")
                            .font(.subheadline)
                        Spacer()
                        Text("\(Int(responseSpeed))s")
                            .font(.subheadline)
                            .foregroundColor(.accentTeal)
                    }

                    Slider(value: $responseSpeed, in: 0...10, step: 1)
                        .tint(.accentTeal)

                    HStack {
                        Text("Instant")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        Spacer()
                        Text("10 seconds")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }

                Text("Adding a small delay makes responses feel more natural and human-like.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Section("Retrain AI") {
                Button(action: {}) {
                    HStack {
                        Image(systemName: "arrow.triangle.2.circlepath")
                        Text("Practice Conversation Again")
                    }
                    .foregroundColor(.accentTeal)
                }

                Text("Have another practice conversation to refine how the AI communicates in your style.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .navigationTitle("AI Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Call Automation Settings
struct CallAutomationSettingsView: View {
    @State private var isEnabled = false
    @State private var greetingMessage = "Hello! Thank you for calling. I'm the AI assistant for the agent. How can I help you today?"
    @State private var maxCallDuration: Double = 5.0
    @State private var scheduleEnabled = false
    @State private var scheduleStart = Calendar.current.date(from: DateComponents(hour: 18, minute: 0)) ?? Date()
    @State private var scheduleEnd = Calendar.current.date(from: DateComponents(hour: 9, minute: 0)) ?? Date()

    var body: some View {
        Form {
            Section {
                Toggle(isOn: $isEnabled) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Call Automation")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        Text("AI answers calls when you're unavailable")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .tint(.accentTeal)
            }

            if isEnabled {
                Section("Greeting") {
                    TextEditor(text: $greetingMessage)
                        .frame(minHeight: 60)
                        .font(.subheadline)
                }

                Section("Call Duration") {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Max duration")
                                .font(.subheadline)
                            Spacer()
                            Text("\(Int(maxCallDuration)) min")
                                .font(.subheadline)
                                .foregroundColor(.accentTeal)
                        }

                        Slider(value: $maxCallDuration, in: 1...15, step: 1)
                            .tint(.accentTeal)
                    }
                }

                Section("Schedule") {
                    Toggle("Enable Schedule", isOn: $scheduleEnabled)
                        .tint(.accentTeal)

                    if scheduleEnabled {
                        DatePicker("Active From", selection: $scheduleStart, displayedComponents: .hourAndMinute)
                        DatePicker("Active Until", selection: $scheduleEnd, displayedComponents: .hourAndMinute)

                        Text("AI will only answer calls during these hours. Outside this window, calls go to voicemail.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .navigationTitle("Call Automation")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Appearance Settings
struct AppearanceSettingsView: View {
    @AppStorage("appearance") private var appearance: String = "system"

    var body: some View {
        Form {
            Section("Theme") {
                Picker("Appearance", selection: $appearance) {
                    HStack {
                        Image(systemName: "circle.lefthalf.filled")
                        Text("System")
                    }.tag("system")

                    HStack {
                        Image(systemName: "sun.max.fill")
                        Text("Light")
                    }.tag("light")

                    HStack {
                        Image(systemName: "moon.fill")
                        Text("Dark")
                    }.tag("dark")
                }
                .pickerStyle(.inline)
            }
        }
        .navigationTitle("Appearance")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Help & Support
struct HelpSupportView: View {
    var body: some View {
        List {
            Section("Get Help") {
                Link(destination: URL(string: "https://realestateai.com/help")!) {
                    HStack {
                        Image(systemName: "book.fill")
                            .foregroundColor(.accentTeal)
                        Text("Knowledge Base")
                            .foregroundColor(.primary)
                        Spacer()
                        Image(systemName: "arrow.up.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                Link(destination: URL(string: "mailto:support@realestateai.com")!) {
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundColor(.accentTeal)
                        Text("Email Support")
                            .foregroundColor(.primary)
                        Spacer()
                        Image(systemName: "arrow.up.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }

            Section("FAQ") {
                DisclosureGroup("How does AI lead scoring work?") {
                    Text("Our AI analyzes lead interactions, response times, engagement level, and qualification factors to assign a score from 1-100. Scores update in real-time as conversations progress.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                DisclosureGroup("Is my data secure?") {
                    Text("Yes. All data is encrypted in transit and at rest. We use industry-standard security protocols and never share your data with third parties.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                DisclosureGroup("Can I customize the AI responses?") {
                    Text("Absolutely! Go to AI Settings to adjust voice style, response tone, and greeting messages. You can also retrain the AI with practice conversations.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle("Help & Support")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Privacy Policy
struct PrivacyPolicyView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Privacy Policy")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Last updated: February 2026")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Group {
                    Text("Data Collection")
                        .font(.headline)
                    Text("We collect information you provide directly, including your name, contact information, and business details. We also collect data about your leads and communications to provide our AI-powered services.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text("Data Usage")
                        .font(.headline)
                    Text("Your data is used solely to provide and improve our services. We use AI to analyze conversations, score leads, and generate insights to help you close more deals.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text("Data Security")
                        .font(.headline)
                    Text("We employ industry-standard encryption and security measures to protect your data. All communications are encrypted in transit and at rest.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
        }
        .navigationTitle("Privacy Policy")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Terms of Service
struct TermsView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Terms of Service")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Last updated: February 2026")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Group {
                    Text("Acceptance of Terms")
                        .font(.headline)
                    Text("By using RealEstateAI, you agree to these terms of service. If you do not agree, please do not use the application.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text("Service Description")
                        .font(.headline)
                    Text("RealEstateAI provides AI-powered lead management, communication automation, and CRM integration services for real estate professionals.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text("User Responsibilities")
                        .font(.headline)
                    Text("You are responsible for maintaining the confidentiality of your account and for all activities that occur under your account.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
        }
        .navigationTitle("Terms of Service")
        .navigationBarTitleDisplayMode(.inline)
    }
}
