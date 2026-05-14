import Foundation

struct Game2048State: Equatable {
    /// 4x4 grid; 0 means empty
    var grid: [[Int]]
    var score: Int
    var gameOver: Bool

    static let size = 4

    static var emptyGrid: [[Int]] {
        Array(repeating: Array(repeating: 0, count: size), count: size)
    }

    static let initial = Game2048State(grid: emptyGrid, score: 0, gameOver: false)
}

extension Game2048State: Codable {
    enum CodingKeys: String, CodingKey {
        case grid, score, gameOver
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        grid = try c.decodeIfPresent([[Int]].self, forKey: .grid) ?? Game2048State.emptyGrid
        score = try c.decodeIfPresent(Int.self, forKey: .score) ?? 0
        gameOver = try c.decodeIfPresent(Bool.self, forKey: .gameOver) ?? false
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(grid, forKey: .grid)
        try c.encode(score, forKey: .score)
        try c.encode(gameOver, forKey: .gameOver)
    }
}
