import SwiftUI

struct BaseView: View {
    @EnvironmentObject private var store: GameStore

    private var vm: BaseViewModel { BaseViewModel(store: store) }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    baseVisual
                    currencies
                    upgradeCard
                    unlocksHint
                }
                .padding()
            }
            .cosmicScreen()
            .navigationTitle("Base")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var baseVisual: some View {
        VStack(spacing: 12) {
            HStack(spacing: 16) {
                Text("🏗️")
                    .font(.system(size: 52))
                Image(systemName: "building.2.fill")
                    .font(.system(size: 56))
                    .symbolRenderingMode(.multicolor)
                Text("🛰️")
                    .font(.system(size: 44))
            }
            Text("Space Base Level \(store.spaceBase.level)")
                .font(.title2.weight(.bold))
                .foregroundStyle(.white)
            if store.spaceBase.level >= SpaceBase.maxLevel {
                Text("Maximum level reached")
                    .font(.subheadline)
                    .foregroundStyle(Theme.gold)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private var currencies: some View {
        HStack {
            Label {
                Text("\(store.player.resources) resources")
                    .font(.subheadline.weight(.semibold))
            } icon: {
                Text("💎")
            }
            Spacer()
            Label {
                Text("\(store.player.crystals) crystals")
                    .font(.subheadline.weight(.semibold))
            } icon: {
                Text("💠")
            }
        }
        .foregroundStyle(.white)
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var upgradeCard: some View {
        let costs = vm.costs
        let can = vm.canUpgrade
        return VStack(alignment: .leading, spacing: 12) {
            Text("Next upgrade")
                .font(.headline)
                .foregroundStyle(.white)
            if store.canUpgradeBase() {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Label("Resources: \(costs.resources)", systemImage: "diamond.fill")
                        Label("Crystals: \(costs.crystals)", systemImage: "sparkle")
                    }
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.9))
                    Spacer()
                }
                Text("Higher levels unlock more collectibles and cards in the Collection tab.")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.65))
                Button {
                    store.upgradeBase()
                } label: {
                    Label("Upgrade Base", systemImage: "arrow.up.circle.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(Theme.accent)
                .disabled(!can)
            } else {
                Text("Your base is fully upgraded.")
                    .foregroundStyle(.white.opacity(0.8))
            }
        }
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var unlocksHint: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Progression")
                .font(.headline)
                .foregroundStyle(.white)
            Text("Reach base levels 5, 10, 15, and 20 to access the rarest collectibles.")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.7))
        }
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    BaseView()
        .environmentObject(GameStore())
}
