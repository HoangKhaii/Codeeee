import SwiftUI

struct NextCallCard: View {
    let schedule: CallSchedule?
    let onDetail: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Cuộc gọi tiếp theo")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(GhostTheme.textSecondary)
                Spacer()
                Image(systemName: "phone.fill")
                    .foregroundStyle(GhostTheme.pink)
            }

            if let schedule {
                Text(formattedSchedule(schedule.scheduledAt))
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                HStack(spacing: 10) {
                    NeonHeartAvatar(size: 44, systemIcon: "sparkles")
                    Text("Luna sẽ gọi cho bạn")
                        .font(.caption)
                        .foregroundStyle(GhostTheme.textSecondary)
                }
            } else {
                Text("Chưa đặt lịch gọi")
                    .font(.title3.bold())
                    .foregroundStyle(.white.opacity(0.8))
            }

            Button(action: onDetail) {
                Text("Xem chi tiết")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(GhostTheme.pink)
            }
        }
        .padding(20)
        .background(GhostTheme.card)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(GhostTheme.pink.opacity(0.25), lineWidth: 1)
        )
    }

    private func formattedSchedule(_ date: Date) -> String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "vi_VN")
        f.dateFormat = "HH:mm EEEE, dd/MM/yyyy"
        return f.string(from: date)
    }
}

struct QuickActionGrid: View {
    let onSchedule: () -> Void
    let onHistory: () -> Void
    let onChat: () -> Void
    let onProfile: () -> Void

    private let items: [(String, String, Int)] = [
        ("calendar.badge.clock", "Đặt lịch gọi", 0),
        ("clock.fill", "Lịch sử", 1),
        ("message.fill", "Chat với AI", 2),
        ("person.fill", "Hồ sơ", 3)
    ]

    var body: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            ForEach(items, id: \.2) { icon, title, tag in
                Button {
                    switch tag {
                    case 0: onSchedule()
                    case 1: onHistory()
                    case 2: onChat()
                    default: onProfile()
                    }
                } label: {
                    VStack(spacing: 10) {
                        Image(systemName: icon)
                            .font(.title2)
                            .foregroundStyle(GhostTheme.pink)
                        Text(title)
                            .font(.caption.weight(.medium))
                            .foregroundStyle(.white)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(GhostTheme.card.opacity(0.9))
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                }
            }
        }
    }
}

struct AIGirlfriendCard: View {
    let persona: AIPersona

    var body: some View {
        HStack(spacing: 14) {
            NeonHeartAvatar(size: 56, systemIcon: "heart.fill")
            VStack(alignment: .leading, spacing: 4) {
                Text(persona.name)
                    .font(.headline)
                    .foregroundStyle(.white)
                Text(persona.description)
                    .font(.caption)
                    .foregroundStyle(GhostTheme.textSecondary)
                    .lineLimit(2)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(GhostTheme.textSecondary)
        }
        .padding(16)
        .background(GhostTheme.card.opacity(0.85))
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}
