import Foundation

struct CollectibleItem: Codable, Equatable, Identifiable {
    let id: UUID
    let name: String
    let emoji: String
    let sfSymbol: String
    let cost: Int
    /// Minimum base level before this item can be purchased
    let requiredBaseLevel: Int
    var isUnlocked: Bool
}
