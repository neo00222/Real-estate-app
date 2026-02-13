import SwiftUI

@main
struct RealEstateAIApp: App {
    @StateObject private var appState = AppState()
    @StateObject private var leadsViewModel = LeadsViewModel()
    @StateObject private var homeViewModel = HomeViewModel()
    @StateObject private var aiAssistantViewModel = AIAssistantViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
                .environmentObject(leadsViewModel)
                .environmentObject(homeViewModel)
                .environmentObject(aiAssistantViewModel)
        }
    }
}
