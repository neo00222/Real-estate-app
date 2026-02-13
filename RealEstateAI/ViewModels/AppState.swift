import SwiftUI

class AppState: ObservableObject {
    @Published var isOnboarded: Bool {
        didSet {
            UserDefaults.standard.set(isOnboarded, forKey: "isOnboarded")
        }
    }

    @Published var agent: Agent
    @Published var selectedTab: Int = 0

    init() {
        self.isOnboarded = UserDefaults.standard.bool(forKey: "isOnboarded")
        self.agent = Agent.empty
    }

    func completeOnboarding(agent: Agent) {
        self.agent = agent
        self.isOnboarded = true
    }

    func resetOnboarding() {
        self.isOnboarded = false
        self.agent = Agent.empty
    }
}
