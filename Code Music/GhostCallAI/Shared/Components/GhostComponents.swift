import SwiftUI

struct GhostTextField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    var isSecure = false
    var keyboard: UIKeyboardType = .default

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(GhostTheme.pink)
                .frame(width: 22)
            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                        .keyboardType(keyboard)
                        .textInputAutocapitalization(keyboard == .emailAddress ? .never : .sentences)
                }
            }
            .foregroundStyle(GhostTheme.textPrimary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(GhostTheme.card.opacity(0.85))
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
    }
}

struct GradientButton: View {
    let title: String
    var isLoading = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                if isLoading {
                    ProgressView().tint(.white)
                }
                Text(title)
                    .font(.headline)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(GhostTheme.primaryGradient)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: GhostTheme.glowPink, radius: 12, y: 4)
        }
        .disabled(isLoading)
    }
}

struct OutlineButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .foregroundStyle(GhostTheme.pink)
                .overlay(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(GhostTheme.primaryGradient, lineWidth: 2)
                )
        }
    }
}

struct NeonHeartAvatar: View {
    var size: CGFloat = 120
    var systemIcon: String = "person.fill"

    var body: some View {
        ZStack {
            NeonHeartShape()
                .stroke(GhostTheme.primaryGradient, lineWidth: 3)
                .frame(width: size, height: size * 0.9)
                .shadow(color: GhostTheme.glowPink, radius: 16)

            Circle()
                .fill(GhostTheme.card)
                .frame(width: size * 0.55, height: size * 0.55)
                .overlay(
                    Image(systemName: systemIcon)
                        .font(.system(size: size * 0.22))
                        .foregroundStyle(GhostTheme.primaryGradient)
                )
        }
    }
}

struct GhostLogo: View {
    var body: some View {
        HStack(spacing: 6) {
            Text("GhostCall")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
            Text("AI")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(GhostTheme.pink)
            Image(systemName: "heart.fill")
                .foregroundStyle(GhostTheme.pink)
        }
    }
}

struct SocialLoginRow: View {
    var body: some View {
        HStack(spacing: 20) {
            ForEach(["apple.logo", "g.circle.fill", "f.circle.fill"], id: \.self) { icon in
                Button {} label: {
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundStyle(.white)
                        .frame(width: 48, height: 48)
                        .background(GhostTheme.card)
                        .clipShape(Circle())
                }
            }
        }
    }
}

struct MessageBubble: View {
    let message: ChatMessage

    var isUser: Bool { message.sender == .user }

    var body: some View {
        HStack {
            if isUser { Spacer(minLength: 48) }
            Text(message.text)
                .font(.subheadline)
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    isUser
                        ? AnyShapeStyle(GhostTheme.primaryGradient)
                        : AnyShapeStyle(GhostTheme.card)
                )
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            if !isUser { Spacer(minLength: 48) }
        }
    }
}
