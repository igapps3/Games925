import SwiftUI

struct LaunchView: View {
    @EnvironmentObject private var gameStore: GameStore

    @AppStorage(StorageKeys.onboardingCompleted) private var onboardingCompleted = false

    @State private var phase: LaunchPhase = .splash
    @State private var splashLogoScale: CGFloat = 0.6
    @State private var splashLogoOpacity: Double = 0
    @State private var ringRotation: Double = 0
    @State private var titleOffset: CGFloat = 20
    @State private var titleOpacity: Double = 0
    @State private var glowPulse: CGFloat = 1

    private enum LaunchPhase {
        case splash
        case onboarding
        case main
    }

    var body: some View {
        ZStack {
            switch phase {
            case .splash:
                splashContent
                    .transition(.opacity)
            case .onboarding:
                OnboardingView(replayMode: false, hasCompletedOnboarding: $onboardingCompleted) {
                    withAnimation(.easeInOut(duration: 0.45)) {
                        phase = .main
                    }
                }
                .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity), removal: .opacity))
            case .main:
                ContentView()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.4), value: phase)
        .task {
            await runSplashSequence()
        }
    }

    private var splashContent: some View {
        ZStack {
            LinearGradient(
                colors: [Theme.backgroundTop, Theme.backgroundBottom],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 32) {
                ZStack {
                    Circle()
                        .stroke(
                            AngularGradient(
                                colors: [Theme.accent, .purple, .blue, Theme.accent],
                                center: .center
                            ),
                            lineWidth: 4
                        )
                        .frame(width: 140, height: 140)
                        .rotationEffect(.degrees(ringRotation))

                    Circle()
                        .fill(Color.white.opacity(0.06))
                        .frame(width: 120, height: 120)

                    Text("🪐")
                        .font(.system(size: 72))
                        .scaleEffect(splashLogoScale * glowPulse)
                        .opacity(splashLogoOpacity)
                }

                VStack(spacing: 8) {
                    Text("NovaCore")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Text("Loading station…")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.65))
                }
                .offset(y: titleOffset)
                .opacity(titleOpacity)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.65, dampingFraction: 0.72)) {
                splashLogoScale = 1
                splashLogoOpacity = 1
            }
            withAnimation(.easeOut(duration: 0.55).delay(0.15)) {
                titleOffset = 0
                titleOpacity = 1
            }
            withAnimation(.linear(duration: 2.2).repeatForever(autoreverses: false)) {
                ringRotation = 360
            }
            withAnimation(.easeInOut(duration: 1.1).repeatForever(autoreverses: true)) {
                glowPulse = 1.06
            }
        }
    }

    @MainActor
    private func runSplashSequence() async {
        try? await Task.sleep(nanoseconds: 2_000_000_000)
        guard phase == .splash else { return }
        withAnimation(.easeInOut(duration: 0.5)) {
            if onboardingCompleted {
                phase = .main
            } else {
                phase = .onboarding
            }
        }
    }
}

#Preview {
    LaunchView()
        .environmentObject(GameStore())
}
