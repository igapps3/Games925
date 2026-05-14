import Foundation

enum AchievementRequirement: Equatable {
    case firstTap
    case totalResourcesEarned(Int)
    case totalCrystalsEarned(Int)
    case firstMerge
    case baseLevel(Int)
    case unlockFirstCard
    case gamesPlayed(Int)
    case highestTile(Int)
    case totalTaps(Int)
    case tapUpgradeLevel(Int)
}

struct Achievement: Codable, Equatable, Identifiable {
    let id: UUID
    let title: String
    let description: String
    let emoji: String
    let sfSymbol: String
    var isUnlocked: Bool
    let requirement: AchievementRequirement

    enum CodingKeys: String, CodingKey {
        case id, title, description, emoji, sfSymbol, isUnlocked, requirementKind, requirementValue
    }

    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        emoji: String,
        sfSymbol: String,
        isUnlocked: Bool = false,
        requirement: AchievementRequirement
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.emoji = emoji
        self.sfSymbol = sfSymbol
        self.isUnlocked = isUnlocked
        self.requirement = requirement
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(UUID.self, forKey: .id)
        title = try c.decode(String.self, forKey: .title)
        description = try c.decode(String.self, forKey: .description)
        emoji = try c.decode(String.self, forKey: .emoji)
        sfSymbol = try c.decode(String.self, forKey: .sfSymbol)
        isUnlocked = try c.decode(Bool.self, forKey: .isUnlocked)
        let kind = try c.decode(String.self, forKey: .requirementKind)
        let value = try c.decodeIfPresent(Int.self, forKey: .requirementValue) ?? 0
        switch kind {
        case "firstTap": requirement = .firstTap
        case "totalResourcesEarned": requirement = .totalResourcesEarned(value)
        case "totalCrystalsEarned": requirement = .totalCrystalsEarned(value)
        case "firstMerge": requirement = .firstMerge
        case "baseLevel": requirement = .baseLevel(value)
        case "unlockFirstCard": requirement = .unlockFirstCard
        case "gamesPlayed": requirement = .gamesPlayed(value)
        case "highestTile": requirement = .highestTile(value)
        case "totalTaps": requirement = .totalTaps(value)
        case "tapUpgradeLevel": requirement = .tapUpgradeLevel(value)
        default: requirement = .firstTap
        }
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .id)
        try c.encode(title, forKey: .title)
        try c.encode(description, forKey: .description)
        try c.encode(emoji, forKey: .emoji)
        try c.encode(sfSymbol, forKey: .sfSymbol)
        try c.encode(isUnlocked, forKey: .isUnlocked)
        switch requirement {
        case .firstTap:
            try c.encode("firstTap", forKey: .requirementKind)
        case .totalResourcesEarned(let v):
            try c.encode("totalResourcesEarned", forKey: .requirementKind)
            try c.encode(v, forKey: .requirementValue)
        case .totalCrystalsEarned(let v):
            try c.encode("totalCrystalsEarned", forKey: .requirementKind)
            try c.encode(v, forKey: .requirementValue)
        case .firstMerge:
            try c.encode("firstMerge", forKey: .requirementKind)
        case .baseLevel(let v):
            try c.encode("baseLevel", forKey: .requirementKind)
            try c.encode(v, forKey: .requirementValue)
        case .unlockFirstCard:
            try c.encode("unlockFirstCard", forKey: .requirementKind)
        case .gamesPlayed(let v):
            try c.encode("gamesPlayed", forKey: .requirementKind)
            try c.encode(v, forKey: .requirementValue)
        case .highestTile(let v):
            try c.encode("highestTile", forKey: .requirementKind)
            try c.encode(v, forKey: .requirementValue)
        case .totalTaps(let v):
            try c.encode("totalTaps", forKey: .requirementKind)
            try c.encode(v, forKey: .requirementValue)
        case .tapUpgradeLevel(let v):
            try c.encode("tapUpgradeLevel", forKey: .requirementKind)
            try c.encode(v, forKey: .requirementValue)
        }
    }
}
