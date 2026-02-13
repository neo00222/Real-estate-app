import SwiftUI

struct AIAssistantView: View {
    @EnvironmentObject var aiViewModel: AIAssistantViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Messages area
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            // Suggested queries (shown when few messages)
                            if aiViewModel.messages.count <= 1 {
                                suggestedQueriesSection
                            }

                            ForEach(aiViewModel.messages) { message in
                                ChatBubbleView(message: message)
                                    .id(message.id)
                            }

                            if aiViewModel.isTyping {
                                AITypingIndicator()
                                    .id("ai-typing")
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    }
                    .onChange(of: aiViewModel.messages.count) { _, _ in
                        withAnimation {
                            if let lastId = aiViewModel.messages.last?.id {
                                proxy.scrollTo(lastId, anchor: .bottom)
                            }
                        }
                    }
                }

                // Input area
                inputArea
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("AI Assistant")
        }
    }

    // MARK: - Suggested Queries
    private var suggestedQueriesSection: some View {
        VStack(spacing: 12) {
            Text("Quick Actions")
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.secondary)
                .padding(.top, 8)

            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 10) {
                ForEach(aiViewModel.suggestedQueries) { query in
                    Button(action: { aiViewModel.sendSuggestedQuery(query) }) {
                        VStack(spacing: 8) {
                            Image(systemName: query.icon)
                                .font(.system(size: 22))
                                .foregroundColor(.accentTeal)

                            Text(query.title)
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.primary)

                            Text(query.subtitle)
                                .font(.caption2)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .padding(.horizontal, 8)
                        .background(Color.cardBackground)
                        .cornerRadius(12)
                    }
                }
            }
        }
        .padding(.bottom, 8)
    }

    // MARK: - Input Area
    private var inputArea: some View {
        VStack(spacing: 0) {
            Divider()

            HStack(spacing: 12) {
                // Voice input button
                Button(action: { aiViewModel.toggleRecording() }) {
                    ZStack {
                        Circle()
                            .fill(aiViewModel.isRecording ? Color.scoreRed.opacity(0.15) : Color(.systemGray6))
                            .frame(width: 40, height: 40)

                        Image(systemName: aiViewModel.isRecording ? "waveform" : "mic.fill")
                            .font(.system(size: 18))
                            .foregroundColor(aiViewModel.isRecording ? .scoreRed : .accentTeal)
                    }
                }

                // Text field
                HStack {
                    TextField("Ask about your leads...", text: $aiViewModel.inputText)
                        .font(.body)
                        .submitLabel(.send)
                        .onSubmit { aiViewModel.sendMessage() }

                    if !aiViewModel.inputText.isEmpty {
                        Button(action: { aiViewModel.sendMessage() }) {
                            Image(systemName: "arrow.up.circle.fill")
                                .font(.system(size: 30))
                                .foregroundColor(.accentTeal)
                        }
                    }
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color(.systemGray6))
                .cornerRadius(22)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Color(.systemBackground))
        }
    }
}

struct AITypingIndicator: View {
    @State private var animating = false

    var body: some View {
        HStack {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color.accentTeal.opacity(0.15))
                        .frame(width: 28, height: 28)

                    Image(systemName: "sparkles")
                        .font(.system(size: 12))
                        .foregroundColor(.accentTeal)
                }

                HStack(spacing: 4) {
                    ForEach(0..<3) { index in
                        Circle()
                            .fill(Color.accentTeal.opacity(0.6))
                            .frame(width: 8, height: 8)
                            .scaleEffect(animating ? 1.0 : 0.5)
                            .animation(
                                .easeInOut(duration: 0.6)
                                .repeatForever()
                                .delay(Double(index) * 0.2),
                                value: animating
                            )
                    }
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color(.systemGray5))
                .cornerRadius(18)
            }

            Spacer()
        }
        .onAppear { animating = true }
    }
}
