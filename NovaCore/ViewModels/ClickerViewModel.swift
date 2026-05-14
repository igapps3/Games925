import Foundation

/// MVVM helper: formats clicker presentation from `GameStore` state.
@MainActor
struct ClickerViewModel {
    let store: GameStore

    var resources: Int { store.player.resources }
    var crystals: Int { store.player.crystals }
    var tapPower: Int { store.player.tapPower }
    var upgradeCost: Int { store.tapUpgradeCost() }
    var canUpgrade: Bool { store.player.resources >= upgradeCost }
}
