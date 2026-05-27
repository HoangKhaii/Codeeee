import SwiftUI

struct IncomingCallView: View {
    @EnvironmentObject var appState: AppState
    @State private var pulse = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.2, green: 0.05, blue: 0.3),
                    GhostTheme.background
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 28) {
                Spacer()
                Text("Bạn gái AI đang gọi cho bạn...")
                    .font(.headline)
                    .foregroundStyle(GhostTheme.textSecondary)

                ZStack {
                    Circle()
                        .stroke(GhostTheme.pink.opacity(0.3), lineWidth: 2)
                        .frame(width: pulse ? 220 : 180, height: pulse ? 220 : 180)
                        .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: pulse)

                    NeonHeartAvatar(size: 160, systemIcon: "heart.fill")
                }

                Text("Luna")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                WaveformBars()
                    .padding(.vertical, 8)

                Spacer()

                HStack(spacing: 60) {
                    callActionButton(
                        title: "Từ chối",
                        icon: "phone.down.fill",
                        color: GhostTheme.declineRed
                    ) {
                        appState.declineIncomingCall()
                    }

                    callActionButton(
                        title: "Trả lời",
                        icon: "phone.fill",
                        color: GhostTheme.acceptGreen
                    ) {
                        appState.acceptIncomingCall()
                    }
                }
                .padding(.bottom, 48)
            }
        }
        .onAppear { pulse = true }
    }

    private func callActionButton(title: String, icon: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 64, height: 64)
                    .background(color)
                    .clipShape(Circle())
                Text(title)
                    .font(.caption)
                    .foregroundStyle(GhostTheme.textSecondary)
            }
        }
    }
}
