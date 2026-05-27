import Foundation
import SwiftUI

@MainActor
final class AppState: ObservableObject {
    @Published var route: AppRoute = .splash
    @Published var currentUser: User?
    @Published var selectedTab: MainTab = .home
    @Published var nextCall: CallSchedule?
    @Published var callLogs: [CallLog] = MockData.callLogs
    @Published var messages: [ChatMessage] = MockData.initialMessages
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var successMessage: String?

    @Published var callAnswered: Bool?
    @Published var showEndCallOverlay = false

    private var callTimer: Timer?

    var isLoggedIn: Bool { currentUser != nil }

    init() {
        if let user = AuthService.shared.restoreSession() {
            currentUser = user
            nextCall = ScheduleService.shared.loadSchedule()
            route = .main
        }
    }

    // MARK: - Auth

    func login(emailOrUsername: String, password: String) async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            currentUser = try await AuthService.shared.login(emailOrUsername: emailOrUsername, password: password)
            route = .main
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func register(
        username: String,
        displayName: String,
        phone: String,
        email: String,
        password: String,
        confirmPassword: String
    ) async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            currentUser = try await AuthService.shared.register(
                username: username,
                displayName: displayName,
                phone: phone,
                email: email,
                password: password,
                confirmPassword: confirmPassword
            )
            route = .main
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func logout() {
        AuthService.shared.logout()
        currentUser = nil
        cancelCallTimer()
        route = .login
    }

    // MARK: - Schedule

    func saveSchedule(at date: Date, repeatDaily: Bool) {
        let schedule = ScheduleService.shared.saveSchedule(at: date, repeatDaily: repeatDaily)
        nextCall = schedule
        successMessage = "Đã lưu lịch gọi AI"
        scheduleCallTimer(for: date)
    }

    func scheduleCallTimer(for date: Date) {
        cancelCallTimer()
        let interval = date.timeIntervalSinceNow
        guard interval > 0 else { return }
        callTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: false) { [weak self] _ in
            Task { @MainActor in
                self?.triggerIncomingCall()
            }
        }
    }

    func cancelCallTimer() {
        callTimer?.invalidate()
        callTimer = nil
    }

    func triggerIncomingCall() {
        guard isLoggedIn else { return }
        route = .incomingCall
    }

    /// Demo: mô phỏng cuộc gọi ngay
    func simulateIncomingCallNow() {
        triggerIncomingCall()
    }

    // MARK: - Call flow

    func acceptIncomingCall() {
        route = .activeCall
        callAnswered = nil
        showEndCallOverlay = false
    }

    func declineIncomingCall() {
        appendCallLog(status: .declined)
        route = .main
    }

    func respondToAIQuestion(yes: Bool) {
        callAnswered = yes
        if yes {
            appendCallLog(status: .answered, duration: 3)
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                self.route = .main
                self.selectedTab = .chat
            }
        } else {
            appendCallLog(status: .ended)
            showEndCallOverlay = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                self.showEndCallOverlay = false
                self.route = .main
            }
        }
    }

    func endActiveCall() {
        appendCallLog(status: .ended)
        route = .main
    }

    private func appendCallLog(status: CallStatus, duration: Int? = nil) {
        callLogs.insert(
            CallLog(id: UUID().uuidString, date: Date(), status: status, durationMinutes: duration),
            at: 0
        )
    }

    // MARK: - Chat

    func sendMessage(_ text: String) async {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let userMsg = ChatMessage(id: UUID().uuidString, sender: .user, text: trimmed, createdAt: Date())
        messages.append(userMsg)
        do {
            let reply = try await ChatService.shared.sendMessage(trimmed)
            messages.append(reply)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
