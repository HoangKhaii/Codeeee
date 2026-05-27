import Foundation

struct User: Codable, Identifiable, Equatable {
    let id: String
    var username: String
    var displayName: String
    var phoneNumber: String
    var email: String
    var aiGirlfriendName: String
    var personality: String
    var isPremium: Bool
    var joinedAt: Date

    var initials: String {
        let parts = displayName.split(separator: " ")
        if parts.count >= 2 {
            return String(parts[0].prefix(1) + parts[1].prefix(1)).uppercased()
        }
        return String(displayName.prefix(2)).uppercased()
    }
}

struct AIPersona: Identifiable, Equatable {
    let id: String
    let name: String
    let tagline: String
    let description: String
}
