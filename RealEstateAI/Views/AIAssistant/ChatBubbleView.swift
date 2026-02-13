import SwiftUI

struct ChatBubbleView: View {
    let message: ChatMessage

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            if message.isFromUser {
                Spacer(minLength: 50)
            } else {
                // AI avatar
                ZStack {
                    Circle()
                        .fill(Color.accentTeal.opacity(0.15))
                        .frame(width: 28, height: 28)

                    Image(systemName: message.messageType == .system ? "info.circle.fill" : "sparkles")
                        .font(.system(size: 12))
                        .foregroundColor(.accentTeal)
                }
                .padding(.top, 4)
            }

            VStack(alignment: message.isFromUser ? .trailing : .leading, spacing: 4) {
                if !message.isFromUser && message.messageType != .system {
                    Text("AI Assistant")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }

                if message.messageType == .system {
                    // System message style
                    Text(message.content)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                } else {
                    // Regular message bubble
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
            }

            if !message.isFromUser {
                Spacer(minLength: 50)
            }
        }
    }
}
