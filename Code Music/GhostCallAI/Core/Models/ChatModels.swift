import Foundation

enum MessageSender: String, Codable {
    case user
    case ai
}

struct ChatMessage: Identifiable, Equatable {
    let id: String
    let sender: MessageSender
    let text: String
    let createdAt: Date
}
