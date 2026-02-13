import Foundation

struct ChatMessage: Identifiable, Hashable {
    let id: UUID
    var content: String
    var timestamp: Date
    var isFromUser: Bool
    var messageType: MessageType

    enum MessageType: String, Hashable {
        case text
        case voice
        case system
    }

    var timeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: timestamp)
    }

    static func userMessage(_ content: String) -> ChatMessage {
        ChatMessage(
            id: UUID(),
            content: content,
            timestamp: Date(),
            isFromUser: true,
            messageType: .text
        )
    }

    static func aiMessage(_ content: String) -> ChatMessage {
        ChatMessage(
            id: UUID(),
            content: content,
            timestamp: Date(),
            isFromUser: false,
            messageType: .text
        )
    }

    static func systemMessage(_ content: String) -> ChatMessage {
        ChatMessage(
            id: UUID(),
            content: content,
            timestamp: Date(),
            isFromUser: false,
            messageType: .system
        )
    }
}
