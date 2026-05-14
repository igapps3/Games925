import Combine
import Foundation
import SwiftUI

@MainActor
final class GameStore: ObservableObject {
    @Published private(set) var player: Player
    @Published private(set) var clickerState: ClickerState
    @Published private(set) var game2048State: Game2048State
    @Published private(set) var spaceBase: SpaceBase
    @Published private(set) var collectibles: [CollectibleItem]
    @Published private(set) var cards: [Card]
    @Published private(set) var achievements: [Achievement]
    @Published private(set) var statistics: Statistics

    /// Shown when an achievement unlocks (simple toast string).
    @Published var achievementToast: String?
    @Published var achievementToastSF: String?

    init() {
        if let snapshot = StorageManager.loadSnapshot() {
            player = snapshot.player
            clickerState = snapshot.clickerState
            game2048State = snapshot.game2048State
            spaceBase = snapshot.spaceBase
            collectibles = snapshot.collectibles
            cards = snapshot.cards
            achievements = snapshot.achievements
            statistics = snapshot.statistics
            checkAchievements()
        } else {
            var snap = GameSnapshot.fresh()
            snap.game2048State = Game2048State(
                grid: Game2048Engine.spawnInitialGrid(),
                score: 0,
                gameOver: false
            )
            player = snap.player
            clickerState = snap.clickerState
            game2048State = snap.game2048State
            spaceBase = snap.spaceBase
            collectibles = snap.collectibles
            cards = snap.cards
            achievements = snap.achievements
            statistics = snap.statistics
            persist()
            checkAchievements()
        }
    }

    // MARK: - Clicker

    func tapCore() {
        let gain = max(1, player.tapPower)
        var p = player
        p.resources += gain
        player = p
        var cs = clickerState
        cs.totalTaps += 1
        cs.totalResourcesEarned += gain
        clickerState = cs
        var st = statistics
        st.totalTaps += 1
        st.totalResourcesEarned += gain
        statistics = st
        checkAchievements()
        persist()
    }

    func tapUpgradeCost() -> Int {
        let l = player.tapUpgradeLevel
        return 25 + l * l * 20
    }

    func upgradeTapPower() {
        let cost = tapUpgradeCost()
        var p = player
        guard p.resources >= cost else { return }
        p.resources -= cost
        p.tapUpgradeLevel += 1
        p.tapPower += 1
        player = p
        checkAchievements()
        persist()
    }

    // MARK: - 2048

    func move2048(_ direction: GridDirection) {
        guard !game2048State.gameOver else { return }
        let result = Game2048Engine.move(grid: game2048State.grid, direction: direction)
        guard result.changed else { return }

        var newGrid = result.grid
        let score = game2048State.score + result.scoreDelta
        newGrid = Game2048Engine.addRandomTile(to: newGrid)

        let maxTile = Game2048Engine.maxTile(newGrid)
        var st = statistics
        if maxTile > st.highestTile {
            st.highestTile = maxTile
        }
        st.total2048Merges += result.merges
        let crystalGain = result.merges * 2 + max(0, result.scoreDelta / 24)
        var p = player
        if crystalGain > 0 {
            p.crystals += crystalGain
            st.totalCrystalsEarned += crystalGain
        }
        player = p
        statistics = st

        let over = !Game2048Engine.hasAnyMove(newGrid)
        game2048State = Game2048State(grid: newGrid, score: score, gameOver: over)

        checkAchievements()
        persist()
    }

    func startNew2048Game() {
        var st = statistics
        st.gamesPlayed += 1
        statistics = st
        game2048State = Game2048State(
            grid: Game2048Engine.spawnInitialGrid(),
            score: 0,
            gameOver: false
        )
        checkAchievements()
        persist()
    }

    // MARK: - Base

    func canUpgradeBase() -> Bool {
        spaceBase.level < SpaceBase.maxLevel
    }

    func upgradeBase() {
        guard canUpgradeBase() else { return }
        let costs = spaceBase.upgradeCosts()
        var p = player
        guard p.resources >= costs.resources, p.crystals >= costs.crystals else { return }
        p.resources -= costs.resources
        p.crystals -= costs.crystals
        player = p
        var b = spaceBase
        b.level += 1
        spaceBase = b
        checkAchievements()
        persist()
    }

    // MARK: - Collection

    func unlockCollectible(id: UUID) {
        guard let idx = collectibles.firstIndex(where: { $0.id == id }) else { return }
        var item = collectibles[idx]
        guard !item.isUnlocked else { return }
        guard spaceBase.level >= item.requiredBaseLevel else { return }
        var p = player
        guard p.crystals >= item.cost else { return }
        p.crystals -= item.cost
        player = p
        item.isUnlocked = true
        var col = collectibles
        col[idx] = item
        collectibles = col
        checkAchievements()
        persist()
    }

    func unlockCard(id: UUID) {
        guard let idx = cards.firstIndex(where: { $0.id == id }) else { return }
        var card = cards[idx]
        guard !card.isUnlocked else { return }
        guard spaceBase.level >= card.requiredBaseLevel else { return }
        var p = player
        guard p.crystals >= card.cost else { return }
        p.crystals -= card.cost
        player = p
        card.isUnlocked = true
        var deck = cards
        deck[idx] = card
        cards = deck
        checkAchievements()
        persist()
    }

    // MARK: - Achievements

    func checkAchievements() {
        var list = achievements
        var changed = false
        var toastTitle: String?
        var toastSF: String?
        for i in list.indices {
            guard !list[i].isUnlocked else { continue }
            if evaluate(list[i].requirement) {
                list[i].isUnlocked = true
                changed = true
                toastTitle = "Unlocked: \(list[i].title)"
                toastSF = list[i].sfSymbol
            }
        }
        if changed {
            achievements = list
            achievementToast = toastTitle
            achievementToastSF = toastSF
            dismissToastSoon()
            persist()
        }
    }

    private func evaluate(_ req: AchievementRequirement) -> Bool {
        switch req {
        case .firstTap:
            statistics.totalTaps >= 1
        case .totalResourcesEarned(let n):
            statistics.totalResourcesEarned >= n
        case .totalCrystalsEarned(let n):
            statistics.totalCrystalsEarned >= n
        case .firstMerge:
            statistics.total2048Merges >= 1
        case .baseLevel(let n):
            spaceBase.level >= n
        case .unlockFirstCard:
            cards.contains { $0.isUnlocked }
        case .gamesPlayed(let n):
            statistics.gamesPlayed >= n
        case .highestTile(let n):
            statistics.highestTile >= n
        case .totalTaps(let n):
            statistics.totalTaps >= n
        case .tapUpgradeLevel(let n):
            player.tapUpgradeLevel >= n
        }
    }

    private func dismissToastSoon() {
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 2_500_000_000)
            achievementToast = nil
            achievementToastSF = nil
        }
    }

    // MARK: - Persistence & reset

    func persist() {
        let snapshot = GameSnapshot(
            player: player,
            clickerState: clickerState,
            game2048State: game2048State,
            spaceBase: spaceBase,
            collectibles: collectibles,
            cards: cards,
            achievements: achievements,
            statistics: statistics
        )
        StorageManager.saveSnapshot(snapshot)
    }

    func resetAllData() {
        StorageManager.clear()
        let snap = GameSnapshot.fresh()
        player = snap.player
        clickerState = snap.clickerState
        game2048State = Game2048State(
            grid: Game2048Engine.spawnInitialGrid(),
            score: 0,
            gameOver: false
        )
        spaceBase = snap.spaceBase
        collectibles = snap.collectibles
        cards = snap.cards
        achievements = snap.achievements
        statistics = snap.statistics
        achievementToast = nil
        achievementToastSF = nil
        persist()
    }

    func applyDemoData() {
        player = Player(resources: 50_000, crystals: 2_000, tapPower: 12, tapUpgradeLevel: 11)
        clickerState = ClickerState(totalTaps: 1_200, totalResourcesEarned: 40_000)
        spaceBase = SpaceBase(level: 12)
        statistics = Statistics(
            totalTaps: 1_200,
            totalResourcesEarned: 40_000,
            totalCrystalsEarned: 1_500,
            gamesPlayed: 6,
            highestTile: 512,
            total2048Merges: 80
        )
        game2048State = Game2048State(
            grid: Game2048Engine.spawnInitialGrid(),
            score: 4_000,
            gameOver: false
        )
        collectibles = collectibles.map {
            var c = $0
            if c.requiredBaseLevel <= 12 { c.isUnlocked = true }
            return c
        }
        cards = cards.map {
            var c = $0
            if c.requiredBaseLevel <= 10 { c.isUnlocked = true }
            return c
        }
        achievements = achievements.map {
            var a = $0
            a.isUnlocked = true
            return a
        }
        achievementToast = "Demo data loaded"
        achievementToastSF = "wand.and.stars"
        dismissToastSoon()
        persist()
    }
}
