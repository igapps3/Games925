import Foundation

enum GameContentFactory {
    static var defaultCollectibles: [CollectibleItem] {
        [
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-000000000001")!,
                name: "Ancient Meteorite",
                emoji: "☄️",
                sfSymbol: "sparkles",
                cost: 15,
                requiredBaseLevel: 1,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-000000000002")!,
                name: "Solar Flare Shard",
                emoji: "🌟",
                sfSymbol: "sun.max.fill",
                cost: 25,
                requiredBaseLevel: 2,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-000000000003")!,
                name: "Lunar Relic",
                emoji: "🌙",
                sfSymbol: "moon.stars.fill",
                cost: 35,
                requiredBaseLevel: 3,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-000000000004")!,
                name: "Nebula Essence",
                emoji: "🌌",
                sfSymbol: "cloud.fill",
                cost: 45,
                requiredBaseLevel: 4,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-000000000005")!,
                name: "Quantum Core",
                emoji: "⚛️",
                sfSymbol: "atom",
                cost: 60,
                requiredBaseLevel: 5,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-000000000006")!,
                name: "Wormhole Fragment",
                emoji: "🌀",
                sfSymbol: "circle.hexagongrid.fill",
                cost: 75,
                requiredBaseLevel: 7,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-000000000007")!,
                name: "Satellite Beacon",
                emoji: "🛰️",
                sfSymbol: "antenna.radiowaves.left.and.right",
                cost: 90,
                requiredBaseLevel: 9,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-000000000008")!,
                name: "Dark Matter Sample",
                emoji: "🕳️",
                sfSymbol: "circle.dotted",
                cost: 110,
                requiredBaseLevel: 11,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-000000000009")!,
                name: "Plasma Cell",
                emoji: "🔋",
                sfSymbol: "bolt.fill",
                cost: 130,
                requiredBaseLevel: 13,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-00000000000A")!,
                name: "Stellar Compass",
                emoji: "🧭",
                sfSymbol: "location.north.fill",
                cost: 150,
                requiredBaseLevel: 15,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-00000000000B")!,
                name: "Cosmic Key",
                emoji: "🔑",
                sfSymbol: "key.fill",
                cost: 175,
                requiredBaseLevel: 17,
                isUnlocked: false
            ),
            CollectibleItem(
                id: UUID(uuidString: "10000000-0000-4000-8000-00000000000C")!,
                name: "Galactic Crown",
                emoji: "👑",
                sfSymbol: "crown.fill",
                cost: 200,
                requiredBaseLevel: 20,
                isUnlocked: false
            )
        ]
    }

    static var defaultCards: [Card] {
        [
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000001")!, title: "Mercury", description: "Smallest planet, closest to the Sun.", emoji: "☿️", cost: 10, requiredBaseLevel: 1, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000002")!, title: "Venus", description: "Hottest planet with a thick atmosphere.", emoji: "♀️", cost: 12, requiredBaseLevel: 1, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000003")!, title: "Earth", description: "Our home planet with liquid water and life.", emoji: "🌍", cost: 12, requiredBaseLevel: 1, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000004")!, title: "Mars", description: "The Red Planet with polar ice caps.", emoji: "🔴", cost: 14, requiredBaseLevel: 1, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000005")!, title: "Jupiter", description: "Largest planet, a stormy gas giant.", emoji: "🪐", cost: 16, requiredBaseLevel: 2, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000006")!, title: "Saturn", description: "Famous for its stunning ring system.", emoji: "🪐", cost: 18, requiredBaseLevel: 2, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000007")!, title: "Uranus", description: "Ice giant tilted on its side.", emoji: "💠", cost: 20, requiredBaseLevel: 3, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000008")!, title: "Neptune", description: "Deep blue ice giant with supersonic winds.", emoji: "🔵", cost: 22, requiredBaseLevel: 3, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000009")!, title: "Red Giant", description: "A dying star that swells to enormous size.", emoji: "🔴", cost: 24, requiredBaseLevel: 4, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-00000000000A")!, title: "White Dwarf", description: "Dense remnant core of a dead star.", emoji: "⚪️", cost: 26, requiredBaseLevel: 4, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-00000000000B")!, title: "Neutron Star", description: "Incredibly dense collapsed stellar core.", emoji: "✨", cost: 28, requiredBaseLevel: 5, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-00000000000C")!, title: "Pulsar", description: "Rotating neutron star emitting radio beams.", emoji: "📡", cost: 30, requiredBaseLevel: 5, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-00000000000D")!, title: "Black Hole", description: "Region where gravity prevents light escape.", emoji: "🕳️", cost: 32, requiredBaseLevel: 6, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-00000000000E")!, title: "Supernova", description: "Explosive death of a massive star.", emoji: "💥", cost: 34, requiredBaseLevel: 6, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-00000000000F")!, title: "Nebula", description: "Cloud of gas and dust where stars form.", emoji: "🌫️", cost: 24, requiredBaseLevel: 7, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000010")!, title: "Galaxy", description: "Massive system of stars, gas, and dust.", emoji: "🌌", cost: 36, requiredBaseLevel: 7, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000011")!, title: "Comet", description: "Icy body that grows a glowing tail near the Sun.", emoji: "☄️", cost: 22, requiredBaseLevel: 8, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000012")!, title: "Asteroid", description: "Rocky object orbiting the Sun.", emoji: "🪨", cost: 20, requiredBaseLevel: 8, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000013")!, title: "Astronaut", description: "Trained traveler who works in space.", emoji: "👨‍🚀", cost: 28, requiredBaseLevel: 9, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000014")!, title: "Space Station", description: "Orbiting laboratory for science and crews.", emoji: "🛰️", cost: 30, requiredBaseLevel: 9, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000015")!, title: "Lunar Module", description: "Vehicle used to land on the Moon.", emoji: "🛸", cost: 32, requiredBaseLevel: 10, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000016")!, title: "Rover", description: "Robot explorer rolling across alien terrain.", emoji: "🤖", cost: 30, requiredBaseLevel: 10, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000017")!, title: "Exoplanet", description: "Planet orbiting a star outside our solar system.", emoji: "🪐", cost: 34, requiredBaseLevel: 11, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000018")!, title: "Cosmic Microwave", description: "Ancient light echo from the early universe.", emoji: "📻", cost: 36, requiredBaseLevel: 12, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-000000000019")!, title: "Dark Matter", description: "Invisible mass shaping galaxies.", emoji: "🌑", cost: 38, requiredBaseLevel: 13, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-00000000001A")!, title: "Gravitational Wave", description: "Ripple in spacetime from massive events.", emoji: "〰️", cost: 40, requiredBaseLevel: 14, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-00000000001B")!, title: "Quasar", description: "Extremely bright active galactic nucleus.", emoji: "💡", cost: 42, requiredBaseLevel: 15, isUnlocked: false),
            Card(id: UUID(uuidString: "20000000-0000-4000-8000-00000000001C")!, title: "Kuiper Belt", description: "Ring of icy bodies beyond Neptune.", emoji: "❄️", cost: 44, requiredBaseLevel: 16, isUnlocked: false)
        ]
    }

    static var defaultAchievements: [Achievement] {
        [
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-000000000001")!, title: "First Step", description: "Tap the core once.", emoji: "👆", sfSymbol: "hand.tap.fill", requirement: .firstTap),
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-000000000002")!, title: "Resource Collector", description: "Earn 100 resources in total.", emoji: "💎", sfSymbol: "diamond.fill", requirement: .totalResourcesEarned(100)),
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-000000000003")!, title: "Crystal Hunter", description: "Earn 50 crystals in total.", emoji: "💠", sfSymbol: "sparkle", requirement: .totalCrystalsEarned(50)),
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-000000000004")!, title: "Merge Master", description: "Perform your first merge in 2048.", emoji: "🔗", sfSymbol: "square.stack.3d.up.fill", requirement: .firstMerge),
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-000000000005")!, title: "Base Builder", description: "Reach base level 5.", emoji: "🏗️", sfSymbol: "building.2.fill", requirement: .baseLevel(5)),
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-000000000006")!, title: "Collector", description: "Unlock your first info card.", emoji: "🃏", sfSymbol: "rectangle.on.rectangle.angled", requirement: .unlockFirstCard),
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-000000000007")!, title: "Dedicated Player", description: "Play 10 games of 2048.", emoji: "🎮", sfSymbol: "gamecontroller.fill", requirement: .gamesPlayed(10)),
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-000000000008")!, title: "Tile Champion", description: "Reach tile 512 in any game.", emoji: "🔢", sfSymbol: "square.grid.3x3.fill", requirement: .highestTile(512)),
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-000000000009")!, title: "Wealthy", description: "Earn 10,000 resources in total.", emoji: "💰", sfSymbol: "banknote.fill", requirement: .totalResourcesEarned(10_000)),
            Achievement(id: UUID(uuidString: "30000000-0000-4000-8000-00000000000A")!, title: "Power Tapper", description: "Upgrade tap power 10 times.", emoji: "⚡️", sfSymbol: "bolt.circle.fill", requirement: .tapUpgradeLevel(10))
        ]
    }
}
