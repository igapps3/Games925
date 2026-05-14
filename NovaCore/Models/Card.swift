import Foundation

struct Card: Codable, Equatable, Identifiable {
    let id: UUID
    let title: String
    let description: String
    let emoji: String
    let cost: Int
    let requiredBaseLevel: Int
    var isUnlocked: Bool
}
