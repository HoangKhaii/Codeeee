import SwiftUI

struct RootView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        Group {
            switch appState.route {
            case .splash:
                SplashView()
            case .login:
                LoginView()
            case .register:
                RegisterView()
            case .main:
                MainTabView()
            case .incomingCall:
                IncomingCallView()
            case .activeCall:
                ActiveCallView()
            }
        }
        .animation(.easeInOut(duration: 0.35), value: appState.route)
    }
}
