import SwiftUI

struct MainTabBar: View {
    @Binding var selected: MainTab
    let onCall: () -> Void

    var body: some View {
        HStack {
            tabButton(.home)
            tabButton(.history)
            callButton
            tabButton(.chat)
            tabButton(.profile)
        }
        .padding(.horizontal, 8)
        .padding(.top, 10)
        .padding(.bottom, 24)
        .background(
            GhostTheme.backgroundElevated
                .shadow(color: .black.opacity(0.4), radius: 20, y: -4)
        )
    }

    private func tabButton(_ tab: MainTab) -> some View {
        Button {
            selected = tab
        } label: {
            VStack(spacing: 4) {
                Image(systemName: tab.icon)
                    .font(.system(size: 20))
                Text(tab.title)
                    .font(.system(size: 9))
            }
            .foregroundStyle(selected == tab ? GhostTheme.pink : GhostTheme.textSecondary)
            .frame(maxWidth: .infinity)
        }
    }

    private var callButton: some View {
        Button(action: onCall) {
            ZStack {
                Circle()
                    .fill(GhostTheme.primaryGradient)
                    .frame(width: 56, height: 56)
                    .shadow(color: GhostTheme.glowPink, radius: 12, y: 4)
                Image(systemName: "phone.fill")
                    .font(.title3)
                    .foregroundStyle(.white)
            }
        }
        .offset(y: -18)
    }
}
