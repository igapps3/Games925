import Foundation

struct ClickerState: Codable, Equatable {
    var totalTaps: Int
    var totalResourcesEarned: Int

    static let initial = ClickerState(totalTaps: 0, totalResourcesEarned: 0)
}
