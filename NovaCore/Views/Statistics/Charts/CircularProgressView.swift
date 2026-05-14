import SwiftUI

struct CircularProgressView: View {
    let title: String
    let value: Double
    let max: Double

    private var progress: CGFloat {
        guard max > 0 else { return 0 }
        return CGFloat(min(1, value / max))
    }

    var body: some View {
        VStack(spacing: 10) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white)
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.12), lineWidth: 12)
                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(
                            AngularGradient(
                                colors: [Theme.accent, .purple, Theme.accent],
                                center: .center
                            ),
                            style: StrokeStyle(lineWidth: 12, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .animation(.easeOut(duration: 0.45), value: progress)
                    VStack(spacing: 2) {
                        Text("\(Int(value))")
                            .font(.title3.monospacedDigit().weight(.bold))
                            .foregroundStyle(.white)
                        Text("of \(Int(max))")
                            .font(.caption2)
                            .foregroundStyle(.white.opacity(0.65))
                    }
                }
                .frame(width: 120, height: 120)
        }
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
