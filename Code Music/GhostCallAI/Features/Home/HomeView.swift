import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    var onSchedule: () -> Void
    var onHistory: () -> Void
    var onChat: () -> Void
    var onProfile: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Xin chào, \(appState.currentUser?.displayName ?? "bạn") ❤️")
                            .font(.title2.bold())
                            .foregroundStyle(.white)
                        Text("Hôm nay bạn thế nào?")
                            .font(.subheadline)
                            .foregroundStyle(GhostTheme.textSecondary)
                    }
                    Spacer()
                    Button {} label: {
                        Image(systemName: "bell.fill")
                            .foregroundStyle(.white)
                            .padding(10)
                            .background(GhostTheme.card)
                            .clipShape(Circle())
                    }
                }

                NextCallCard(schedule: appState.nextCall) {
                    onSchedule()
                }

                QuickActionGrid(
                    onSchedule: onSchedule,
                    onHistory: onHistory,
                    onChat: onChat,
                    onProfile: onProfile
                )

                Text("Bạn gái AI của bạn")
                    .font(.headline)
                    .foregroundStyle(.white)

                AIGirlfriendCard(persona: MockData.luna)

                Button {
                    appState.simulateIncomingCallNow()
                } label: {
                    Label("Demo: Mô phỏng cuộc gọi ngay", systemImage: "phone.arrow.down.left.fill")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(GhostTheme.pink)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(GhostTheme.card.opacity(0.6))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 100)
        }
        .ghostBackground()
        .alert("Thành công", isPresented: .constant(appState.successMessage != nil)) {
            Button("OK") { appState.successMessage = nil }
        } message: {
            Text(appState.successMessage ?? "")
        }
    }
}
