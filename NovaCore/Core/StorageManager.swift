import Foundation

/// Local persistence using `UserDefaults` (same backing store as `@AppStorage` String/Data keys).
enum StorageManager {
    static func loadSnapshot() -> GameSnapshot? {
        guard let data = UserDefaults.standard.data(forKey: StorageKeys.gameData) else {
            return nil
        }
        return try? JSONDecoder().decode(GameSnapshot.self, from: data)
    }

    static func saveSnapshot(_ snapshot: GameSnapshot) {
        guard let data = try? JSONEncoder().encode(snapshot) else { return }
        UserDefaults.standard.set(data, forKey: StorageKeys.gameData)
    }

    static func clear() {
        UserDefaults.standard.removeObject(forKey: StorageKeys.gameData)
    }
}
