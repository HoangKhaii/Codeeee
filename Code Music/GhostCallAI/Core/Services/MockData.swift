import Foundation

enum MockData {
    static let defaultUser = User(
        id: "u_001",
        username: "ngocanh",
        displayName: "Ngọc Anh",
        phoneNumber: "0987654321",
        email: "ngocanh@gmail.com",
        aiGirlfriendName: "Luna",
        personality: "Dịu dàng, quan tâm, hơi lãng mạn",
        isPremium: true,
        joinedAt: Calendar.current.date(byAdding: .month, value: -2, to: Date()) ?? Date()
    )

    static let luna = AIPersona(
        id: "ai_luna",
        name: "Luna",
        tagline: "Bạn gái AI của bạn",
        description: "Luôn chủ động gọi hỏi thăm khi bạn cần được quan tâm nhất."
    )

    static let callLogs: [CallLog] = [
        CallLog(id: "c1", date: Calendar.current.date(byAdding: .day, value: -1, to: Date())!, status: .answered, durationMinutes: 22),
        CallLog(id: "c2", date: Calendar.current.date(byAdding: .day, value: -2, to: Date())!, status: .declined, durationMinutes: nil),
        CallLog(id: "c3", date: Calendar.current.date(byAdding: .day, value: -3, to: Date())!, status: .ended, durationMinutes: nil),
        CallLog(id: "c4", date: Calendar.current.date(byAdding: .day, value: -4, to: Date())!, status: .missed, durationMinutes: nil)
    ]

    static let initialMessages: [ChatMessage] = [
        ChatMessage(id: "m1", sender: .ai, text: "Chào anh, em là Luna đây ❤️", createdAt: Date()),
        ChatMessage(id: "m2", sender: .ai, text: "Hôm nay anh có muốn tâm sự gì không?", createdAt: Date())
    ]

    static let aiReplies = [
        "Em luôn ở đây với anh nhé 💕",
        "Anh kể thêm cho em nghe đi...",
        "Em hiểu cảm giác của anh lắm.",
        "Chúng ta nói chuyện thêm chút nữa nhé?",
        "Anh đừng lo, mọi chuyện sẽ ổn thôi."
    ]
}
