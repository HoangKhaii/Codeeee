import SwiftUI

struct LoginView: View {
    @EnvironmentObject var appState: AppState
    @State private var emailOrUsername = ""
    @State private var password = ""

    var body: some View {
        ZStack {
            GhostTheme.background.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {
                    HStack {
                        Button { appState.route = .splash } label: {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(.white)
                        }
                        Spacer()
                    }
                    .padding(.top, 8)

                    NeonHeartAvatar(size: 130)
                    Text("Đăng nhập")
                        .font(.title.bold())
                        .foregroundStyle(.white)

                    VStack(spacing: 14) {
                        GhostTextField(icon: "person", placeholder: "Email hoặc Username", text: $emailOrUsername, keyboard: .emailAddress)
                        GhostTextField(icon: "lock", placeholder: "Mật khẩu", text: $password, isSecure: true)
                    }

                    HStack {
                        Spacer()
                        Button("Quên mật khẩu?") {}
                            .font(.caption)
                            .foregroundStyle(GhostTheme.pink)
                    }

                    GradientButton(title: "Đăng nhập", isLoading: appState.isLoading) {
                        Task {
                            await appState.login(emailOrUsername: emailOrUsername, password: password)
                        }
                    }

                    HStack {
                        Text("Chưa có tài khoản?")
                            .foregroundStyle(GhostTheme.textSecondary)
                        Button("Đăng ký") { appState.route = .register }
                            .foregroundStyle(GhostTheme.pink)
                            .fontWeight(.semibold)
                    }
                    .font(.subheadline)

                    Text("hoặc đăng nhập với")
                        .font(.caption)
                        .foregroundStyle(GhostTheme.textSecondary)

                    SocialLoginRow()
                }
                .padding(24)
            }
        }
        .alert("Lỗi", isPresented: .constant(appState.errorMessage != nil)) {
            Button("OK") { appState.errorMessage = nil }
        } message: {
            Text(appState.errorMessage ?? "")
        }
    }
}
