import Foundation

enum AppRoute: Equatable {
    case splash
    case login
    case register
    case main
    case incomingCall
    case activeCall
}

enum MainTab: Int, CaseIterable {
    case home
    case history
    case chat
    case profile

    var title: String {
        switch self {
        case .home: return "Trang chủ"
        case .history: return "Lịch sử"
        case .chat: return "Chat"
        case .profile: return "Hồ sơ"
        }
    }

    var icon: String {
        switch self {
        case .home: return "house.fill"
        case .history: return "clock.fill"
        case .chat: return "message.fill"
        case .profile: return "person.fill"
        }
    }
}
