import SwiftUI

struct TileView: View {
    let value: Int

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(background)
            if value > 0 {
                Text("\(value)")
                    .font(.system(size: value >= 1000 ? 22 : 28, weight: .heavy, design: .rounded))
                    .foregroundStyle(foreground)
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }

    private var background: Color {
        switch value {
        case 0: return Color.white.opacity(0.06)
        case 2: return Color(red: 0.75, green: 0.78, blue: 0.9)
        case 4: return Color(red: 0.65, green: 0.72, blue: 0.95)
        case 8: return Color(red: 0.45, green: 0.65, blue: 1.0)
        case 16: return Color(red: 0.35, green: 0.55, blue: 1.0)
        case 32: return Color(red: 0.25, green: 0.45, blue: 0.95)
        case 64: return Color(red: 0.2, green: 0.35, blue: 0.85)
        default:
            if value >= 2048 { return Color.purple.opacity(0.85) }
            if value >= 1024 { return Color.indigo.opacity(0.85) }
            if value >= 512 { return Color.blue.opacity(0.85) }
            if value >= 256 { return Color.cyan.opacity(0.75) }
            if value >= 128 { return Color.teal.opacity(0.75) }
            return Color.blue.opacity(0.65)
        }
    }

    private var foreground: Color {
        value <= 4 ? Color.black.opacity(0.75) : Color.white
    }
}
