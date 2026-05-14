import Foundation

enum GridDirection: String, CaseIterable {
    case up, down, left, right
}

enum Game2048Engine {
    private nonisolated static let size = 4

    /// Single row/column merge toward index 0 (left / top).
    nonisolated static func mergeLine(_ line: [Int]) -> (line: [Int], scoreDelta: Int, merges: Int) {
        let nums = line.filter { $0 != 0 }
        var i = 0
        var out: [Int] = []
        var scoreDelta = 0
        var merges = 0
        while i < nums.count {
            if i + 1 < nums.count, nums[i] == nums[i + 1] {
                let v = nums[i] * 2
                out.append(v)
                scoreDelta += v
                merges += 1
                i += 2
            } else {
                out.append(nums[i])
                i += 1
            }
        }
        while out.count < size {
            out.append(0)
        }
        return (Array(out.prefix(size)), scoreDelta, merges)
    }

    nonisolated static func transpose(_ grid: [[Int]]) -> [[Int]] {
        (0 ..< size).map { c in
            (0 ..< size).map { r in grid[r][c] }
        }
    }

    nonisolated static func move(grid: [[Int]], direction: GridDirection) -> (grid: [[Int]], scoreDelta: Int, merges: Int, changed: Bool) {
        var next = grid
        var totalScore = 0
        var totalMerges = 0

        /// Merge each row toward the **left** (index 0).
        func mergeRowsLeft(_ rows: inout [[Int]]) {
            for r in 0 ..< size {
                let m = mergeLine(rows[r])
                rows[r] = m.line
                totalScore += m.scoreDelta
                totalMerges += m.merges
            }
        }

        /// Merge each row toward the **right** (index `size - 1`).
        func mergeRowsRight(_ rows: inout [[Int]]) {
            for r in 0 ..< size {
                let m = mergeLine(Array(rows[r].reversed()))
                rows[r] = Array(m.line.reversed())
                totalScore += m.scoreDelta
                totalMerges += m.merges
            }
        }

        switch direction {
        case .left:
            mergeRowsLeft(&next)
        case .right:
            mergeRowsRight(&next)
        case .up:
            next = transpose(next)
            mergeRowsLeft(&next)
            next = transpose(next)
        case .down:
            next = transpose(next)
            mergeRowsRight(&next)
            next = transpose(next)
        }

        let changed = next != grid
        return (next, totalScore, totalMerges, changed)
    }

    nonisolated static func hasAnyMove(_ grid: [[Int]]) -> Bool {
        if grid.flatMap({ $0 }).contains(0) { return true }
        for r in 0 ..< size {
            for c in 0 ..< size {
                let v = grid[r][c]
                if c + 1 < size, v == grid[r][c + 1] { return true }
                if r + 1 < size, v == grid[r + 1][c] { return true }
            }
        }
        return false
    }

    nonisolated static func maxTile(_ grid: [[Int]]) -> Int {
        grid.flatMap { $0 }.max() ?? 0
    }

    nonisolated static func randomEmptyCell(in grid: [[Int]]) -> (Int, Int)? {
        var empties: [(Int, Int)] = []
        for r in 0 ..< size {
            for c in 0 ..< size where grid[r][c] == 0 {
                empties.append((r, c))
            }
        }
        return empties.randomElement()
    }

    nonisolated static func addRandomTile(to grid: [[Int]]) -> [[Int]] {
        guard let (r, c) = randomEmptyCell(in: grid) else { return grid }
        var g = grid
        g[r][c] = Int.random(in: 0 ..< 10) == 0 ? 4 : 2
        return g
    }

    nonisolated static func spawnInitialGrid() -> [[Int]] {
        var g = Array(repeating: Array(repeating: 0, count: size), count: size)
        g = addRandomTile(to: g)
        g = addRandomTile(to: g)
        return g
    }
}
