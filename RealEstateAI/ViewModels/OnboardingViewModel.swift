import SwiftUI

class OnboardingViewModel: ObservableObject {
    @Published var currentStep: OnboardingStep = .welcome
    @Published var name: String = ""
    @Published var age: String = ""
    @Published var location: String = ""
    @Published var companyName: String = ""
    @Published var chatAutomation: Bool = true
    @Published var callAutomation: Bool = true
    @Published var practiceMessages: [ChatMessage] = MockData.onboardingPracticeMessages
    @Published var practiceInput: String = ""
    @Published var connectedApps: [Agent.ConnectedApp] = Agent.ConnectedApp.availableApps
    @Published var isTyping: Bool = false

    enum OnboardingStep: Int, CaseIterable {
        case welcome = 0
        case profileSetup = 1
        case featureSelection = 2
        case aiPractice = 3
        case integrationSetup = 4

        var progress: Double {
            Double(rawValue + 1) / Double(OnboardingStep.allCases.count)
        }
    }

    var canProceedFromProfile: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !age.trimmingCharacters(in: .whitespaces).isEmpty &&
        !location.trimmingCharacters(in: .whitespaces).isEmpty &&
        !companyName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func nextStep() {
        if let next = OnboardingStep(rawValue: currentStep.rawValue + 1) {
            withAnimation(.easeInOut(duration: 0.3)) {
                currentStep = next
            }
        }
    }

    func previousStep() {
        if let prev = OnboardingStep(rawValue: currentStep.rawValue - 1) {
            withAnimation(.easeInOut(duration: 0.3)) {
                currentStep = prev
            }
        }
    }

    func sendPracticeMessage() {
        guard !practiceInput.trimmingCharacters(in: .whitespaces).isEmpty else { return }

        let userMessage = ChatMessage.userMessage(practiceInput)
        practiceMessages.append(userMessage)
        practiceInput = ""

        // Simulate AI response
        isTyping = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            guard let self = self else { return }
            self.isTyping = false
            let responses = [
                "That sounds great! What's the neighborhood like? Are there good schools nearby?",
                "Interesting! And what about the commute to the city center? Is there good public transport?",
                "Perfect, that helps a lot. One more question - does the property have a garage or parking space?",
                "Thanks for all the details! When would be a good time to schedule a viewing?",
                "Wonderful! I really appreciate your help. I'll discuss this with my partner and get back to you soon."
            ]
            let responseIndex = min(self.practiceMessages.filter { $0.isFromUser }.count - 1, responses.count - 1)
            let response = responses[max(0, responseIndex)]
            self.practiceMessages.append(ChatMessage.aiMessage(response))
        }
    }

    func toggleApp(_ app: Agent.ConnectedApp) {
        if let index = connectedApps.firstIndex(where: { $0.id == app.id }) {
            connectedApps[index].isConnected.toggle()
        }
    }

    func buildAgent() -> Agent {
        Agent(
            id: UUID(),
            name: name,
            age: Int(age) ?? 0,
            location: location,
            companyName: companyName,
            email: "",
            phone: "",
            chatAutomationEnabled: chatAutomation,
            callAutomationEnabled: callAutomation,
            connectedApps: connectedApps
        )
    }
}
