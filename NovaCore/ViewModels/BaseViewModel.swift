import Foundation

/// MVVM helper: base upgrade presentation.
@MainActor
struct BaseViewModel {
    let store: GameStore

    var level: Int { store.spaceBase.level }
    var costs: (resources: Int, crystals: Int) { store.spaceBase.upgradeCosts() }
    var canUpgrade: Bool {
        guard store.canUpgradeBase() else { return false }
        let c = costs
        return store.player.resources >= c.resources && store.player.crystals >= c.crystals
    }
}
