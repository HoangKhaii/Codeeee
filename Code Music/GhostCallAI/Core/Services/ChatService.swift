import Foundation

final class ChatService {
    static let shared = ChatService()

    func sendMessage(_ text: String) async throws -> ChatMessage {
        try await Task.sleep(nanoseconds: 700_000_000)
        let reply = MockData.aiReplies.randomElement() ?? "Em ở đây với anh nhé."
        return ChatMessage(
            id: UUID().uuidString,
            sender: .ai,
            text: reply,
            createdAt: Date()
        )
    }
}
