import SwiftUI

struct ActiveCallView: View {
    @EnvironmentObject var appState: AppState
    @State private var elapsed = 0
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            GhostTheme.background.ignoresSafeArea()

            VStack(spacing: 24) {
                Text(formattedElapsed)
                    .font(.caption)
                    .foregroundStyle(GhostTheme.textSecondary)
                    .padding(.top, 60)

                NeonHeartAvatar(size: 140, systemIcon: "heart.fill")
                Text("Luna")
                    .font(.title.bold())
                    .foregroundStyle(.white)

                WaveformBars()

                if appState.showEndCallOverlay {
                    endCallContent
                } else if let answered = appState.callAnswered {
                    responseContent(yes: answered)
                } else {
                    questionContent
                }

                Spacer()

                if appState.callAnswered == nil && !appState.showEndCallOverlay {
                    HStack(spacing: 40) {
                        answerButton(title: "Không", yes: false, color: GhostTheme.declineRed)
                        answerButton(title: "Có", yes: true, color: GhostTheme.acceptGreen)
                    }
                    .padding(.bottom, 48)
                }
            }
        }
        .onReceive(timer) { _ in
            if appState.callAnswered == nil && !appState.showEndCallOverlay {
                elapsed += 1
            }
        }
    }

    private var questionContent: some View {
        VStack(spacing: 12) {
            Text("Hiện tại anh có rảnh không?")
                .font(.title3.weight(.semibold))
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Text("Luna đang hỏi bạn...")
                .font(.caption)
                .foregroundStyle(GhostTheme.textSecondary)
        }
    }

    private func responseContent(yes: Bool) -> some View {
        VStack(spacing: 20) {
            Text(yes
                 ? "Vậy thì tuyệt quá! Mình cùng nói chuyện nhé"
                 : "Không sao đâu, khi nào rảnh thì mình nói chuyện nhé")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(GhostTheme.textSecondary)
                .padding(.horizontal, 32)

            if yes {
                GradientButton(title: "Bắt đầu chat") {
                    appState.route = .main
                    appState.selectedTab = .chat
                }
                .padding(.horizontal, 40)
            }
        }
    }

    private var endCallContent: some View {
        VStack(spacing: 16) {
            Image(systemName: "phone.down.fill")
                .font(.largeTitle)
                .foregroundStyle(GhostTheme.declineRed)
            Text("Cuộc gọi đã kết thúc")
                .font(.headline)
                .foregroundStyle(.white)
            Text("Luna sẽ gọi lại khi bạn rảnh nhé")
                .font(.caption)
                .foregroundStyle(GhostTheme.textSecondary)
        }
    }

    private func answerButton(title: String, yes: Bool, color: Color) -> some View {
        Button {
            appState.respondToAIQuestion(yes: yes)
        } label: {
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(width: 120, height: 52)
                .background(color)
                .clipShape(Capsule())
        }
    }

    private var formattedElapsed: String {
        String(format: "%02d:%02d", elapsed / 60, elapsed % 60)
    }
}
