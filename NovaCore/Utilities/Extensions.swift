import SwiftUI

extension View {
    func cosmicScreen() -> some View {
        modifier(CosmicScreenModifier())
    }
}

private struct CosmicScreenModifier: ViewModifier {
    func body(content: Content) -> some View {
        ZStack {
            LinearGradient(
                colors: [Theme.backgroundTop, Theme.backgroundBottom],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            content
        }
    }
}
