import SwiftUI

class AIAssistantViewModel: ObservableObject {
    @Published var messages: [ChatMessage] = MockData.aiWelcomeMessages
    @Published var inputText: String = ""
    @Published var isTyping: Bool = false
    @Published var isRecording: Bool = false

    let suggestedQueries: [SuggestedQuery] = [
        SuggestedQuery(icon: "person.fill", title: "Summarize lead", subtitle: "Get AI summary of any lead"),
        SuggestedQuery(icon: "lightbulb.fill", title: "Tips for lead", subtitle: "Get communication tips"),
        SuggestedQuery(icon: "calendar.badge.plus", title: "Schedule a task", subtitle: "Add tasks on the go"),
        SuggestedQuery(icon: "chart.bar.fill", title: "Pipeline overview", subtitle: "View your sales pipeline")
    ]

    func sendMessage() {
        guard !inputText.trimmingCharacters(in: .whitespaces).isEmpty else { return }

        let userMessage = ChatMessage.userMessage(inputText)
        messages.append(userMessage)
        let query = inputText.lowercased()
        inputText = ""

        isTyping = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            guard let self = self else { return }
            self.isTyping = false

            let response = self.generateResponse(for: query)
            self.messages.append(ChatMessage.aiMessage(response))
        }
    }

    func sendSuggestedQuery(_ query: SuggestedQuery) {
        inputText = query.title
        sendMessage()
    }

    func toggleRecording() {
        isRecording.toggle()
        if !isRecording {
            // Simulate voice input
            inputText = "Tell me about my top leads"
        }
    }

    private func generateResponse(for query: String) -> String {
        if query.contains("sarah") {
            return "Sarah Johnson (Score: 92/100) is your hottest lead right now. She's pre-approved for $900K and very interested in the Palm Beach villa. She's visited twice and asked about closing timelines. I'd recommend scheduling a follow-up showing and preparing an offer strategy. She seems ready to move forward within the next 2 weeks."
        } else if query.contains("summarize") || query.contains("summary") {
            return "Here's your pipeline overview:\n\n• Hot leads (70+): 4 leads - Sarah Johnson (92), Patricia Hughes (88), Michael Chen (85), Emily Rodriguez (78)\n• Warm leads (40-69): 4 leads averaging score 52\n• Cold leads (<40): 4 leads needing nurturing\n\nYour strongest opportunity is Sarah Johnson - she's pre-approved and ready to make an offer on the Palm Beach villa."
        } else if query.contains("tip") || query.contains("advice") {
            return "Here are my top tips for your current pipeline:\n\n1. Sarah Johnson: Strike while the iron is hot - prepare offer docs\n2. Patricia Hughes: Cash buyer, prioritize her - she can close fast\n3. Michael Chen: Lead with ROI data and rental projections\n4. Emily Rodriguez: Include her husband in the next showing\n\nFocus your energy on the top 4 leads for maximum conversion this month."
        } else if query.contains("schedule") || query.contains("task") {
            return "I can help you schedule tasks! Here's what I suggest based on your current pipeline:\n\n• Today: Follow up with Sarah Johnson about the villa viewing\n• Tomorrow: Send CMA report to Michael Chen\n• This week: Schedule weekend showing for Emily & husband\n\nWould you like me to add any of these to your task list?"
        } else if query.contains("pipeline") || query.contains("overview") {
            return "Your current pipeline summary:\n\n📊 Total leads: 12\n🔥 Hot (70+): 4 leads\n🟡 Warm (40-69): 4 leads\n❄️ Cold (<40): 4 leads\n\n💰 Potential deal value: $8.2M\n📞 5 active conversations today\n📱 3 new leads contacted via AI\n\nYour conversion rate this month is trending 15% above average. Keep focusing on Sarah and Patricia for quick wins."
        } else if query.contains("top lead") {
            return "Your top 3 leads right now:\n\n1. Sarah Johnson (92) - Palm Beach Villa - Pre-approved, ready to offer\n2. Patricia Hughes (88) - Wellington Home - Cash buyer, downsizing\n3. Michael Chen (85) - Miami Condo - Investor, analyzing ROI\n\nSarah has the highest engagement and urgency. I'd recommend making her your #1 priority this week."
        } else {
            return "I'm here to help! I can assist you with:\n\n• Lead summaries and insights\n• Communication tips for specific leads\n• Pipeline analysis and stats\n• Task scheduling and reminders\n• Property matching recommendations\n\nTry asking me about a specific lead by name, or ask for your pipeline overview!"
        }
    }
}

struct SuggestedQuery: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let subtitle: String
}
