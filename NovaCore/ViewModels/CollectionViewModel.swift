import Foundation

/// MVVM helper: collection tab derived state.
@MainActor
struct CollectionViewModel {
    let store: GameStore

    var crystals: Int { store.player.crystals }
    var baseLevel: Int { store.spaceBase.level }

    func canUnlock(_ item: CollectibleItem) -> Bool {
        !item.isUnlocked && store.spaceBase.level >= item.requiredBaseLevel && store.player.crystals >= item.cost
    }

    func canUnlock(_ card: Card) -> Bool {
        !card.isUnlocked && store.spaceBase.level >= card.requiredBaseLevel && store.player.crystals >= card.cost
    }
}
