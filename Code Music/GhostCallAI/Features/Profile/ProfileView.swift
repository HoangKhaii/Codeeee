import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                if let user = appState.currentUser {
                    VStack(spacing: 12) {
                        NeonHeartAvatar(size: 100)
                        Text(user.displayName)
                            .font(.title2.bold())
                            .foregroundStyle(.white)
                        Text("@\(user.username)")
                            .foregroundStyle(GhostTheme.textSecondary)
                        if user.isPremium {
                            Text("Premium")
                                .font(.caption.weight(.bold))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(GhostTheme.primaryGradient)
                                .clipShape(Capsule())
                        }
                    }
                    .padding(.top, 20)

                    profileRow("Số điện thoại", user.phoneNumber, icon: "phone.fill")
                    profileRow("Email", user.email, icon: "envelope.fill")
                    profileRow("Ngày tham gia", formattedDate(user.joinedAt), icon: "calendar")
                    profileRow("Bạn gái AI", user.aiGirlfriendName, icon: "heart.fill")
                    profileRow("Tính cách AI", user.personality, icon: "sparkles")

                    NavigationLink {
                        CallHistoryView()
                    } label: {
                        HStack {
                            Image(systemName: "clock.fill")
                                .foregroundStyle(GhostTheme.pink)
                            Text("Lịch sử cuộc gọi")
                                .foregroundStyle(.white)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(GhostTheme.textSecondary)
                        }
                        .padding()
                        .background(GhostTheme.card)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    }

                    Button {
                        appState.logout()
                    } label: {
                        Text("Đăng xuất")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(GhostTheme.declineRed.opacity(0.2))
                            .foregroundStyle(GhostTheme.declineRed)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                }
            }
            .padding(20)
            .padding(.bottom, 100)
        }
        .ghostBackground()
    }

    private func profileRow(_ title: String, _ value: String, icon: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon)
                .foregroundStyle(GhostTheme.pink)
                .frame(width: 24)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(GhostTheme.textSecondary)
                Text(value)
                    .font(.subheadline)
                    .foregroundStyle(.white)
            }
            Spacer()
        }
        .padding()
        .background(GhostTheme.card.opacity(0.85))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private func formattedDate(_ date: Date) -> String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "vi_VN")
        f.dateStyle = .medium
        return f.string(from: date)
    }
}
