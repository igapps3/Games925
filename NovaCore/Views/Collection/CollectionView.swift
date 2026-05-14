import SwiftUI

struct CollectionView: View {
    @EnvironmentObject private var store: GameStore
    @State private var selectedCard: Card?

    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    wallet
                    collectiblesSection
                    cardsSection
                }
                .padding()
            }
            .cosmicScreen()
            .navigationTitle("Collection")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $selectedCard) { card in
                CardDetailSheet(card: card)
                    .environmentObject(store)
            }
        }
    }

    private var wallet: some View {
        HStack {
            Label {
                Text("\(store.player.crystals)")
                    .font(.title3.monospacedDigit().weight(.bold))
            } icon: {
                Text("💠")
            }
            Spacer()
            Label("Base \(store.spaceBase.level)", systemImage: "building.2.fill")
        }
        .foregroundStyle(.white)
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var collectiblesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Collectibles", systemImage: "sparkles")
                .font(.headline)
                .foregroundStyle(.white)
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(store.collectibles) { item in
                    CollectibleGridCell(item: item) {
                        store.unlockCollectible(id: item.id)
                    }
                }
            }
        }
    }

    private var cardsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Info Cards", systemImage: "rectangle.on.rectangle.angled")
                .font(.headline)
                .foregroundStyle(.white)
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(store.cards) { card in
                    CardGridCell(card: card) {
                        if card.isUnlocked {
                            selectedCard = card
                        } else {
                            store.unlockCard(id: card.id)
                        }
                    }
                }
            }
        }
    }
}

private struct CollectibleGridCell: View {
    let item: CollectibleItem
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color.white.opacity(0.08))
                    if item.isUnlocked {
                        Text(item.emoji)
                            .font(.largeTitle)
                        Image(systemName: item.sfSymbol)
                            .font(.title3)
                            .foregroundStyle(Theme.accent)
                            .offset(x: 36, y: -28)
                    } else {
                        Image(systemName: "lock.fill")
                            .font(.title)
                            .foregroundStyle(.white.opacity(0.6))
                        Text("💠 \(item.cost)")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.white.opacity(0.85))
                    }
                }
                .frame(height: 96)
                Text(item.name)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
            }
            .padding(8)
            .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(item.isUnlocked)
        .opacity(item.isUnlocked ? 1 : 0.95)
    }
}

private struct CardGridCell: View {
    let card: Card
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(card.emoji)
                        .font(.title)
                    Spacer()
                    if card.isUnlocked {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(Theme.accent)
                    } else {
                        Image(systemName: "lock.fill")
                            .foregroundStyle(.white.opacity(0.55))
                    }
                }
                Text(card.title)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                if !card.isUnlocked {
                    Text("Base \(card.requiredBaseLevel)+ • 💠 \(card.cost)")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.65))
                } else {
                    Text("Tap to read")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.65))
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

private struct CardDetailSheet: View {
    @EnvironmentObject private var store: GameStore
    @Environment(\.dismiss) private var dismiss
    let card: Card

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text(card.emoji)
                        .font(.system(size: 72))
                    Text(card.title)
                        .font(.title.weight(.bold))
                    Text(card.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
            .navigationTitle("Card")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    CollectionView()
        .environmentObject(GameStore())
}
