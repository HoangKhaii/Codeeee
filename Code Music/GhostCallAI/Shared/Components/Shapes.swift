import SwiftUI

struct NeonHeartShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        path.move(to: CGPoint(x: w * 0.5, y: h * 0.92))
        path.addCurve(
            to: CGPoint(x: 0, y: h * 0.28),
            control1: CGPoint(x: w * 0.5, y: h * 0.72),
            control2: CGPoint(x: 0, y: h * 0.52)
        )
        path.addArc(
            center: CGPoint(x: w * 0.25, y: h * 0.28),
            radius: w * 0.25,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )
        path.addArc(
            center: CGPoint(x: w * 0.75, y: h * 0.28),
            radius: w * 0.25,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )
        path.addCurve(
            to: CGPoint(x: w * 0.5, y: h * 0.92),
            control1: CGPoint(x: w, y: h * 0.52),
            control2: CGPoint(x: w * 0.5, y: h * 0.72)
        )
        return path
    }
}

struct WaveformBars: View {
    @State private var animate = false
    var color: Color = GhostTheme.pink

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<12, id: \.self) { i in
                RoundedRectangle(cornerRadius: 2)
                    .fill(color)
                    .frame(width: 4, height: animate ? CGFloat.random(in: 12...36) : 8)
                    .animation(
                        .easeInOut(duration: 0.35)
                            .repeatForever(autoreverses: true)
                            .delay(Double(i) * 0.05),
                        value: animate
                    )
            }
        }
        .onAppear { animate = true }
    }
}
