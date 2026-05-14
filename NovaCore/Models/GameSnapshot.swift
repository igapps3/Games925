import Foundation

/// Single blob persisted to UserDefaults (AppStorage-compatible key via `StorageManager`).
struct GameSnapshot: Codable, Equatable {
    var player: Player
    var clickerState: ClickerState
    var game2048State: Game2048State
    var spaceBase: SpaceBase
    var collectibles: [CollectibleItem]
    var cards: [Card]
    var achievements: [Achievement]
    var statistics: Statistics

    static func fresh() -> GameSnapshot {
        GameSnapshot(
            player: .initial,
            clickerState: .initial,
            game2048State: .initial,
            spaceBase: .initial,
            collectibles: GameContentFactory.defaultCollectibles,
            cards: GameContentFactory.defaultCards,
            achievements: GameContentFactory.defaultAchievements,
            statistics: .initial
        )
    }
}
