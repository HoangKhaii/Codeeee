import Foundation

enum AuthError: LocalizedError {
    case invalidUsername
    case invalidDisplayName
    case invalidPhone
    case invalidEmail
    case invalidPassword
    case passwordMismatch
    case emptyLogin
    case wrongCredentials

    var errorDescription: String? {
        switch self {
        case .invalidUsername: return "Tên đăng nhập phải từ 4 ký tự, không dấu cách"
        case .invalidDisplayName: return "Vui lòng nhập tên hiển thị"
        case .invalidPhone: return "Số điện thoại không hợp lệ"
        case .invalidEmail: return "Email không hợp lệ"
        case .invalidPassword: return "Mật khẩu tối thiểu 6 ký tự"
        case .passwordMismatch: return "Mật khẩu xác nhận không khớp"
        case .emptyLogin: return "Vui lòng nhập email hoặc username"
        case .wrongCredentials: return "Sai email/username hoặc mật khẩu"
        }
    }
}

final class AuthService {
    static let shared = AuthService()
    private let userKey = "ghost_user"

    func register(
        username: String,
        displayName: String,
        phone: String,
        email: String,
        password: String,
        confirmPassword: String
    ) async throws -> User {
        try validateRegister(username: username, displayName: displayName, phone: phone, email: email, password: password, confirm: confirmPassword)
        try await Task.sleep(nanoseconds: 600_000_000)

        let user = User(
            id: "u_\(UUID().uuidString.prefix(8))",
            username: username,
            displayName: displayName,
            phoneNumber: phone,
            email: email,
            aiGirlfriendName: "Luna",
            personality: "Dịu dàng, quan tâm",
            isPremium: false,
            joinedAt: Date()
        )
        saveSession(user)
        return user
    }

    func login(emailOrUsername: String, password: String) async throws -> User {
        guard !emailOrUsername.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw AuthError.emptyLogin
        }
        guard password.count >= 6 else { throw AuthError.invalidPassword }
        try await Task.sleep(nanoseconds: 500_000_000)

        if emailOrUsername.lowercased().contains("fail") {
            throw AuthError.wrongCredentials
        }
        var user = MockData.defaultUser
        if emailOrUsername.contains("@") {
            user.email = emailOrUsername
        } else {
            user.username = emailOrUsername
        }
        saveSession(user)
        return user
    }

    func restoreSession() -> User? {
        guard let data = UserDefaults.standard.data(forKey: userKey) else { return nil }
        return try? JSONDecoder().decode(User.self, from: data)
    }

    func logout() {
        UserDefaults.standard.removeObject(forKey: userKey)
    }

    private func saveSession(_ user: User) {
        if let data = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(data, forKey: userKey)
        }
    }

    private func validateRegister(
        username: String,
        displayName: String,
        phone: String,
        email: String,
        password: String,
        confirm: String
    ) throws {
        let u = username.trimmingCharacters(in: .whitespaces)
        if u.count < 4 || u.contains(" ") { throw AuthError.invalidUsername }
        if displayName.trimmingCharacters(in: .whitespaces).count < 2 { throw AuthError.invalidDisplayName }
        let phoneClean = phone.filter { $0.isNumber || $0 == "+" }
        let validPhone = (phone.hasPrefix("0") && phoneClean.count >= 10) || phone.hasPrefix("+84")
        if !validPhone { throw AuthError.invalidPhone }
        if !email.contains("@") || !email.contains(".") { throw AuthError.invalidEmail }
        if password.count < 6 { throw AuthError.invalidPassword }
        if password != confirm { throw AuthError.passwordMismatch }
    }
}
