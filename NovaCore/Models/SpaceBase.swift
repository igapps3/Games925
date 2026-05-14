import Foundation

/// Space base progression (renamed from `Base` to avoid Swift standard library clash).
struct SpaceBase: Codable, Equatable {
    var level: Int

    static let maxLevel = 20

    static let initial = SpaceBase(level: 1)

    /// Cost to upgrade from current `level` to `level + 1`.
    func upgradeCosts() -> (resources: Int, crystals: Int) {
        let next = level
        return (next * 1000, next * 50)
    }
}
