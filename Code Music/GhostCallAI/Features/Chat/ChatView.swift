import SwiftUI

struct ChatView: View {
    @EnvironmentObject var appState: AppState
    @State private var inputText = ""

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                NeonHeartAvatar(size: 44, systemIcon: "heart.fill")
                VStack(alignment: .leading, spacing: 2) {
                    Text("Luna")
                        .font(.headline)
                        .foregroundStyle(.white)
                    HStack(spacing: 4) {
                        Circle().fill(GhostTheme.acceptGreen).frame(width: 8, height: 8)
                        Text("Đang online")
                            .font(.caption)
                            .foregroundStyle(GhostTheme.textSecondary)
                    }
                }
                Spacer()
            }
            .padding()
            .background(GhostTheme.backgroundElevated)

            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(appState.messages) { msg in
                            MessageBubble(message: msg)
                                .id(msg.id)
                        }
                    }
                    .padding()
                }
                .onChange(of: appState.messages.count) { _, _ in
                    if let last = appState.messages.last {
                        withAnimation { proxy.scrollTo(last.id, anchor: .bottom) }
                    }
                }
            }

            HStack(spacing: 12) {
                Button {} label: {
                    Image(systemName: "camera.fill")
                        .foregroundStyle(GhostTheme.textSecondary)
                }
                TextField("Nhập tin nhắn...", text: $inputText)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(GhostTheme.card)
                    .clipShape(Capsule())
                    .foregroundStyle(.white)
                Button {} label: {
                    Image(systemName: "mic.fill")
                        .foregroundStyle(GhostTheme.pink)
                }
                Button {
                    Task {
                        await appState.sendMessage(inputText)
                        inputText = ""
                    }
                } label: {
                    Image(systemName: "paperplane.fill")
                        .foregroundStyle(.white)
                        .padding(10)
                        .background(GhostTheme.primaryGradient)
                        .clipShape(Circle())
                }
            }
            .padding()
            .background(GhostTheme.backgroundElevated)
        }
        .ghostBackground()
    }
}
