import SwiftUI

struct OnboardingView: View {
    /// When `true`, finishing only calls `onFinished` (e.g. “How to use” from Settings).
    var replayMode: Bool
    /// Written when the user taps Get Started on first launch; use `.constant(true)` in replay mode.
    @Binding var hasCompletedOnboarding: Bool
    var onFinished: () -> Void

    @State private var page = 0

    private let pages: [(emoji: String, symbol: String, title: String, detail: String)] = [
        ("🚀", "sparkles", "Welcome to NovaCore", "Tap through a quick tour of your offline space station: resources, crystals, base, and collection."),
        ("🪐", "hand.tap.fill", "Clicker", "Tap the energy core to earn resources. Upgrade tap power to gather faster—no auto-clickers."),
        ("🔢", "square.grid.3x3.fill", "2048", "Swipe on the grid to merge tiles. Score points and earn crystals from merges and moves."),
        ("🏗️", "building.2.fill", "Base & Collection", "Spend resources and crystals to level up your base. Unlock collectibles and info cards as you progress."),
        ("⚙️", "gearshape.fill", "Settings & More", "Open Statistics and Achievements from Settings. Everything syncs instantly across tabs.")
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Theme.backgroundTop, Theme.backgroundBottom],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                TabView(selection: $page) {
                    ForEach(Array(pages.enumerated()), id: \.offset) { index, item in
                        OnboardingPageView(
                            emoji: item.emoji,
                            symbol: item.symbol,
                            title: item.title,
                            detail: item.detail,
                            index: index,
                            isActive: page == index
                        )
                        .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .animation(.easeInOut(duration: 0.35), value: page)

                bottomBar
                    .padding(.horizontal, 24)
                    .padding(.bottom, 32)
                    .padding(.top, 8)
            }
        }
    }

    private var bottomBar: some View {
        HStack(spacing: 16) {
            if page > 0 {
                Button("Back") {
                    withAnimation { page -= 1 }
                }
                .foregroundStyle(.white.opacity(0.9))
            }

            Spacer()

            if page < pages.count - 1 {
                Button {
                    withAnimation { page += 1 }
                } label: {
                    Label("Next", systemImage: "arrow.right.circle.fill")
                        .font(.headline)
                }
                .buttonStyle(.borderedProminent)
                .tint(Theme.accent)
            } else {
                Button {
                    if !replayMode {
                        hasCompletedOnboarding = true
                    }
                    onFinished()
                } label: {
                    Text(replayMode ? "Done" : "Get Started")
                        .font(.headline)
                }
                .buttonStyle(.borderedProminent)
                .tint(Theme.accent)
            }
        }
    }
}

private struct OnboardingPageView: View {
    let emoji: String
    let symbol: String
    let title: String
    let detail: String
    let index: Int
    let isActive: Bool

    @State private var animateIn = false

    var body: some View {
        VStack(spacing: 28) {
            Spacer(minLength: 24)

            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Theme.accent.opacity(0.35), Color.purple.opacity(0.15), .clear],
                            center: .center,
                            startRadius: 20,
                            endRadius: 100
                        )
                    )
                    .frame(width: 200, height: 200)
                    .scaleEffect(animateIn ? 1 : 0.6)
                    .opacity(animateIn ? 1 : 0)

                Text(emoji)
                    .font(.system(size: 88))
                    .scaleEffect(animateIn ? 1 : 0.5)
                    .rotationEffect(.degrees(animateIn ? 0 : -12))

                Image(systemName: symbol)
                    .font(.system(size: 36, weight: .semibold))
                    .foregroundStyle(Theme.accent)
                    .offset(x: 72, y: -56)
                    .scaleEffect(animateIn ? 1 : 0.3)
                    .opacity(animateIn ? 1 : 0)
            }
            .frame(height: 200)

            VStack(spacing: 14) {
                Text(title)
                    .font(.title.bold())
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)
                    .offset(y: animateIn ? 0 : 24)
                    .opacity(animateIn ? 1 : 0)

                Text(detail)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white.opacity(0.82))
                    .padding(.horizontal, 8)
                    .offset(y: animateIn ? 0 : 18)
                    .opacity(animateIn ? 1 : 0)
            }
            .padding(.horizontal, 20)

            Spacer()
            Spacer(minLength: 80)
        }
        .onChange(of: isActive) { active in
            guard active else {
                animateIn = false
                return
            }
            animateIn = false
            withAnimation(.spring(response: 0.5, dampingFraction: 0.72)) {
                animateIn = true
            }
        }
        .onAppear {
            if isActive {
                animateIn = false
                DispatchQueue.main.async {
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.72)) {
                        animateIn = true
                    }
                }
            }
        }
    }
}

#Preview("Onboarding") {
    OnboardingView(replayMode: true, hasCompletedOnboarding: .constant(true), onFinished: {})
}
