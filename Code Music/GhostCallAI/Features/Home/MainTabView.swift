import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var appState: AppState
    @State private var showSchedule = false

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch appState.selectedTab {
                case .home:
                    HomeView(
                        onSchedule: { showSchedule = true },
                        onHistory: { appState.selectedTab = .history },
                        onChat: { appState.selectedTab = .chat },
                        onProfile: { appState.selectedTab = .profile }
                    )
                case .history:
                    NavigationStack {
                        CallHistoryView()
                    }
                case .chat:
                    ChatView()
                case .profile:
                    NavigationStack {
                        ProfileView()
                    }
                }
            }

            MainTabBar(selected: $appState.selectedTab) {
                appState.simulateIncomingCallNow()
            }
        }
        .sheet(isPresented: $showSchedule) {
            ScheduleCallView()
                .environmentObject(appState)
        }
    }
}
