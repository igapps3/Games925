import Foundation

struct Statistics: Equatable {
    var totalTaps: Int
    var totalResourcesEarned: Int
    var totalCrystalsEarned: Int
    var gamesPlayed: Int
    var highestTile: Int
    /// Lifetime merges in 2048 (for achievements)
    var total2048Merges: Int

    static let initial = Statistics(
        totalTaps: 0,
        totalResourcesEarned: 0,
        totalCrystalsEarned: 0,
        gamesPlayed: 0,
        highestTile: 0,
        total2048Merges: 0
    )
}

extension Statistics: Codable {
    enum CodingKeys: String, CodingKey {
        case totalTaps
        case totalResourcesEarned
        case totalCrystalsEarned
        case gamesPlayed
        case highestTile
        case total2048Merges
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        totalTaps = try c.decodeIfPresent(Int.self, forKey: .totalTaps) ?? 0
        totalResourcesEarned = try c.decodeIfPresent(Int.self, forKey: .totalResourcesEarned) ?? 0
        totalCrystalsEarned = try c.decodeIfPresent(Int.self, forKey: .totalCrystalsEarned) ?? 0
        gamesPlayed = try c.decodeIfPresent(Int.self, forKey: .gamesPlayed) ?? 0
        highestTile = try c.decodeIfPresent(Int.self, forKey: .highestTile) ?? 0
        total2048Merges = try c.decodeIfPresent(Int.self, forKey: .total2048Merges) ?? 0
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(totalTaps, forKey: .totalTaps)
        try c.encode(totalResourcesEarned, forKey: .totalResourcesEarned)
        try c.encode(totalCrystalsEarned, forKey: .totalCrystalsEarned)
        try c.encode(gamesPlayed, forKey: .gamesPlayed)
        try c.encode(highestTile, forKey: .highestTile)
        try c.encode(total2048Merges, forKey: .total2048Merges)
    }
}
