import SwiftUI

enum Theme {
    static let backgroundTop = Color(red: 0.08, green: 0.05, blue: 0.22)
    static let backgroundBottom = Color(red: 0.02, green: 0.08, blue: 0.18)
    static let accent = Color.cyan
    static let gold = Color(red: 1.0, green: 0.85, blue: 0.35)
    static let cardBackground = Color.white.opacity(0.08)
}

enum StorageKeys {
    /// Persisted game JSON (UserDefaults); mirrors AppStorage-style local persistence.
    static let gameData = "novaCoreGameData"
    /// First-launch onboarding finished.
    static let onboardingCompleted = "novaCoreOnboardingCompleted"
}
