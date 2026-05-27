import SwiftUI

enum GhostTheme {
    static let background = Color(red: 0.04, green: 0.03, blue: 0.10)
    static let backgroundElevated = Color(red: 0.08, green: 0.06, blue: 0.16)
    static let card = Color(red: 0.12, green: 0.09, blue: 0.22)
    static let textPrimary = Color.white
    static let textSecondary = Color.white.opacity(0.62)
    static let indigo = Color(red: 0.39, green: 0.40, blue: 0.95)
    static let pink = Color(red: 1.0, green: 0.18, blue: 0.53)
    static let magenta = Color(red: 0.58, green: 0.20, blue: 0.92)
    static let acceptGreen = Color(red: 0.13, green: 0.77, blue: 0.37)
    static let declineRed = Color(red: 0.94, green: 0.27, blue: 0.27)

    static let primaryGradient = LinearGradient(
        colors: [pink, magenta],
        startPoint: .leading,
        endPoint: .trailing
    )

    static let backgroundGradient = LinearGradient(
        colors: [
            Color(red: 0.06, green: 0.04, blue: 0.14),
            Color(red: 0.02, green: 0.02, blue: 0.08)
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    static let glowPink = Color(red: 1.0, green: 0.2, blue: 0.55).opacity(0.55)
}

struct GhostBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(GhostTheme.backgroundGradient.ignoresSafeArea())
    }
}

extension View {
    func ghostBackground() -> some View {
        modifier(GhostBackground())
    }
}
