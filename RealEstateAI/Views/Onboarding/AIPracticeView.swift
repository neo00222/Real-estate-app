import SwiftUI

struct AIPracticeView: View {
    @ObservedObject var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: 8) {
                Text("Practice with AI")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Chat naturally - the AI will learn your communication style")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .padding(.top, 16)
            .padding(.bottom, 12)

            // Chat area
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        // System message
                        Text("The AI is playing the role of a potential client. Respond as you normally would.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding(.horizontal, 40)
                            .padding(.vertical, 8)
                            .multilineTextAlignment(.center)

                        ForEach(viewModel.practiceMessages) { message in
                            PracticeChatBubble(message: message)
                                .id(message.id)
                        }

                        if viewModel.isTyping {
                            TypingIndicator()
                                .id("typing")
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                }
                .onChange(of: viewModel.practiceMessages.count) { _, _ in
                    withAnimation {
                        if let lastId = viewModel.practiceMessages.last?.id {
                            proxy.scrollTo(lastId, anchor: .bottom)
                        }
                    }
                }
            }

            // Input area
            HStack(spacing: 12) {
                // Mic button
                Button(action: {}) {
                    Image(systemName: "mic.fill")
                        .font(.system(size: 20))
                        .foregroundColor(.accentTeal)
                        .frame(width: 40, height: 40)
                }

                // Text field
                HStack {
                    TextField("Type your reply...", text: $viewModel.practiceInput)
                        .font(.body)
                        .submitLabel(.send)
                        .onSubmit { viewModel.sendPracticeMessage() }

                    if !viewModel.practiceInput.isEmpty {
                        Button(action: { viewModel.sendPracticeMessage() }) {
                            Image(systemName: "arrow.up.circle.fill")
                                .font(.system(size: 28))
                                .foregroundColor(.accentTeal)
                        }
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color(.systemGray6))
                .cornerRadius(20)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color(.systemBackground))

            // Skip / Continue
            HStack(spacing: 16) {
                Button(action: { viewModel.nextStep() }) {
                    Text("Skip for now")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                if viewModel.practiceMessages.filter({ $0.isFromUser }).count >= 2 {
                    Button(action: { viewModel.nextStep() }) {
                        Text("Continue")
                            .primaryButtonStyle()
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 20)
        }
    }
}

struct PracticeChatBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.isFromUser { Spacer(minLength: 60) }

            VStack(alignment: message.isFromUser ? .trailing : .leading, spacing: 4) {
                Text(message.content)
                    .font(.body)
                    .foregroundColor(message.isFromUser ? .white : .primary)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(
                        message.isFromUser ?
                            Color.accentTeal :
                            Color(.systemGray5)
                    )
                    .cornerRadius(18)

                Text(message.timeString)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            if !message.isFromUser { Spacer(minLength: 60) }
        }
    }
}

struct TypingIndicator: View {
    @State private var animating = false

    var body: some View {
        HStack {
            HStack(spacing: 4) {
                ForEach(0..<3) { index in
                    Circle()
                        .fill(Color.gray)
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
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color(.systemGray5))
            .cornerRadius(18)

            Spacer()
        }
        .onAppear { animating = true }
    }
}
