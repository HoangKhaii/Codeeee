import Foundation

struct CallSchedule: Codable, Identifiable, Equatable {
    let id: String
    var scheduledAt: Date
    var repeatDaily: Bool
}

enum CallStatus: String, Codable, CaseIterable {
    case answered
    case declined
    case missed
    case ended

    var label: String {
        switch self {
        case .answered: return "Đã trả lời"
        case .declined: return "Đã từ chối"
        case .missed: return "Nhỡ cuộc gọi"
        case .ended: return "Đã kết thúc"
        }
    }

    var icon: String {
        switch self {
        case .answered: return "phone.fill.arrow.down.left"
        case .declined: return "phone.down.fill"
        case .missed: return "phone.fill.badge.plus"
        case .ended: return "phone.fill"
        }
    }
}

struct CallLog: Identifiable, Equatable {
    let id: String
    let date: Date
    let status: CallStatus
    let durationMinutes: Int?

    var timeFormatted: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "vi_VN")
        f.dateFormat = "HH:mm"
        return f.string(from: date)
    }

    var dateFormatted: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "vi_VN")
        f.dateFormat = "dd/MM/yyyy"
        return f.string(from: date)
    }

    var subtitle: String {
        if let durationMinutes, status == .answered {
            return "\(status.label) · \(durationMinutes) phút"
        }
        return status.label
    }
}

enum HistoryFilter: String, CaseIterable {
    case all = "Tất cả"
    case called = "Đã gọi"
    case ended = "Đã kết thúc"
}
