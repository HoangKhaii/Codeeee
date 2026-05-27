import SwiftUI

struct RegisterView: View {
    @EnvironmentObject var appState: AppState
    @State private var username = ""
    @State private var displayName = ""
    @State private var phone = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var agreedTerms = false

    var body: some View {
        ZStack {
            GhostTheme.background.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 20) {
                    HStack {
                        Button { appState.route = .login } label: {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(.white)
                        }
                        Spacer()
                        Text("Đăng ký tài khoản")
                            .font(.headline)
                            .foregroundStyle(.white)
                        Spacer()
                        Color.clear.frame(width: 24)
                    }

                    ZStack(alignment: .bottomTrailing) {
                        NeonHeartAvatar(size: 100)
                        Image(systemName: "camera.fill")
                            .font(.caption)
                            .foregroundStyle(.white)
                            .padding(8)
                            .background(GhostTheme.pink)
                            .clipShape(Circle())
                            .offset(x: 8, y: 8)
                    }

                    VStack(spacing: 12) {
                        GhostTextField(icon: "at", placeholder: "Username", text: $username)
                        GhostTextField(icon: "person", placeholder: "Display Name", text: $displayName)
                        GhostTextField(icon: "phone", placeholder: "Phone", text: $phone, keyboard: .phonePad)
                        GhostTextField(icon: "envelope", placeholder: "Email", text: $email, keyboard: .emailAddress)
                        GhostTextField(icon: "lock", placeholder: "Password", text: $password, isSecure: true)
                        GhostTextField(icon: "lock.rotation", placeholder: "Confirm Password", text: $confirmPassword, isSecure: true)
                    }

                    Toggle(isOn: $agreedTerms) {
                        Text("Tôi đồng ý với Điều khoản & Chính sách")
                            .font(.caption)
                            .foregroundStyle(GhostTheme.textSecondary)
                    }
                    .tint(GhostTheme.pink)

                    GradientButton(title: "Đăng ký", isLoading: appState.isLoading) {
                        Task {
                            await appState.register(
                                username: username,
                                displayName: displayName,
                                phone: phone,
                                email: email,
                                password: password,
                                confirmPassword: confirmPassword
                            )
                        }
                    }
                    .opacity(agreedTerms ? 1 : 0.5)
                    .disabled(!agreedTerms)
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
