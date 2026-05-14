import Foundation

struct Player: Codable, Equatable {
    var resources: Int
    var crystals: Int
    var tapPower: Int
    var tapUpgradeLevel: Int

    static let initial = Player(
        resources: 0,
        crystals: 0,
        tapPower: 1,
        tapUpgradeLevel: 0
    )
}
