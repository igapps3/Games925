import Foundation

/// MVVM helper: read-only 2048 presentation state.
@MainActor
struct Game2048ViewModel {
    let store: GameStore

    var grid: [[Int]] { store.game2048State.grid }
    var score: Int { store.game2048State.score }
    var gameOver: Bool { store.game2048State.gameOver }
}
