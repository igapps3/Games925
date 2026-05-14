import SwiftUI

struct ClickerView: View {
    @EnvironmentObject private var store: GameStore
    @State private var isTapped = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                header
                Spacer(minLength: 8)
                tapCore
                Spacer(minLength: 8)
                upgradeSection
            }
            .padding()
            .cosmicScreen()
            .navigationTitle("Clicker")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var header: some View {
        VStack(spacing: 12) {
            HStack {
                Label {
                    Text("\(store.player.resources)")
                        .font(.title2.monospacedDigit().weight(.bold))
                } icon: {
                    Text("💎")
                }
                Spacer()
                Label {
                    Text("\(store.player.crystals)")
                        .font(.title2.monospacedDigit().weight(.bold))
                } icon: {
                    Text("💠")
                }
            }
            .foregroundStyle(.white)

            HStack {
                Image(systemName: "bolt.fill")
                    .foregroundStyle(Theme.gold)
                Text("Tap power: \(store.player.tapPower)")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.9))
                Spacer()
            }
        }
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var tapCore: some View {
        Button {
            store.tapCore()
            isTapped = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                isTapped = false
            }
        } label: {
            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color.purple.opacity(0.9), Color.blue.opacity(0.5)],
                            center: .center,
                            startRadius: 10,
                            endRadius: 120
                        )
                    )
                    .frame(width: 220, height: 220)
                    .overlay {
                        Circle()
                            .strokeBorder(Color.white.opacity(0.25), lineWidth: 2)
                    }
                Text("🪐")
                    .font(.system(size: 96))
            }
            .scaleEffect(isTapped ? 1.12 : 1.0)
            .opacity(isTapped ? 0.85 : 1.0)
            .animation(.spring(response: 0.28, dampingFraction: 0.55), value: isTapped)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Energy core")
    }

    private var upgradeSection: some View {
        let vm = ClickerViewModel(store: store)
        return VStack(alignment: .leading, spacing: 12) {
            Text("Upgrades")
                .font(.headline)
                .foregroundStyle(.white)
            let cost = vm.upgradeCost
            let canBuy = vm.canUpgrade
            Button {
                store.upgradeTapPower()
            } label: {
                HStack {
                    Image(systemName: "arrow.up.circle.fill")
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Upgrade tap power")
                            .font(.subheadline.weight(.semibold))
                        Text("Cost: \(cost) 💎")
                            .font(.caption)
                            .opacity(0.85)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.bold))
                }
                .foregroundStyle(.white)
                .padding()
                .background(canBuy ? Theme.accent.opacity(0.35) : Color.gray.opacity(0.25), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .disabled(!canBuy)
        }
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    ClickerView()
        .environmentObject(GameStore())
}
