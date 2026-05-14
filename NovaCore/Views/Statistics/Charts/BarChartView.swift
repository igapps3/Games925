import SwiftUI

struct BarChartEntry: Identifiable {
    let label: String
    let value: Double
    var id: String { label }
}

struct BarChartView: View {
    let title: String
    let entries: [BarChartEntry]
    let maxValue: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white)
            GeometryReader { geo in
                let maxV = max(maxValue, entries.map(\.value).max() ?? 1)
                HStack(alignment: .bottom, spacing: 8) {
                    ForEach(entries) { e in
                        VStack(spacing: 6) {
                            RoundedRectangle(cornerRadius: 6, style: .continuous)
                                .fill(
                                    LinearGradient(
                                        colors: [Theme.accent, Color.blue],
                                        startPoint: .bottom,
                                        endPoint: .top
                                    )
                                )
                                .frame(height: barHeight(e.value, max: maxV, total: geo.size.height - 28))
                            Text(e.label)
                                .font(.caption2)
                                .foregroundStyle(.white.opacity(0.75))
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .frame(maxHeight: .infinity, alignment: .bottom)
            }
            .frame(height: 160)
        }
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private func barHeight(_ v: Double, max: Double, total: CGFloat) -> CGFloat {
        guard max > 0 else { return 0 }
        return CGFloat(v / max) * total
    }
}
