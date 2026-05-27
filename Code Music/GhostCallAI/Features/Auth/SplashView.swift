import SwiftUI

struct SplashView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.15, green: 0.05, blue: 0.25),
                    GhostTheme.background
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()
                ZStack {
                    RoundedRectangle(cornerRadius: 0)
                        .fill(
                            LinearGradient(
                                colors: [.clear, GhostTheme.background],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                    Image(systemName: "building.2.crop.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(
                            LinearGradient(
                                colors: [GhostTheme.pink.opacity(0.3), GhostTheme.magenta.opacity(0.2)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(height: 280)
                        .opacity(0.5)
                }
                .frame(height: 300)

                VStack(spacing: 16) {
                    GhostLogo()
                    Text("AI gọi về cho bạn gái của bạn\nKhi bạn cần nhất ❤️")
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(GhostTheme.textSecondary)
                        .padding(.horizontal, 32)
                }
                .padding(.bottom, 32)

                VStack(spacing: 14) {
                    GradientButton(title: "Đăng nhập") {
                        appState.route = .login
                    }
                    OutlineButton(title: "Đăng ký") {
                        appState.route = .register
                    }
                    Button("Khám phá ngay") {
                        appState.route = .login
                    }
                    .font(.subheadline)
                    .foregroundStyle(GhostTheme.textSecondary)
                }
                .padding(.horizontal, 28)
                .padding(.bottom, 40)
            }
        }
    }
}
