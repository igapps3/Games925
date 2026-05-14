import SwiftUI

struct ToastBanner: View {
    let message: String?
    let systemImage: String?

    var body: some View {
        Group {
            if let message, !message.isEmpty {
                HStack(spacing: 10) {
                    if let systemImage {
                        Image(systemName: systemImage)
                            .symbolRenderingMode(.hierarchical)
                            .foregroundStyle(Theme.accent)
                    }
                    Text(message)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(.ultraThinMaterial, in: Capsule())
                .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .animation(.spring(response: 0.45, dampingFraction: 0.85), value: message)
    }
}
