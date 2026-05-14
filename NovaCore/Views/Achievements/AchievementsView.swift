import SwiftUI

struct AchievementsView: View {
    @EnvironmentObject private var store: GameStore

    var body: some View {
        List {
            ForEach(store.achievements) { a in
                AchievementCardView(achievement: a)
                    .listRowBackground(Color.white.opacity(0.06))
            }
        }
        .scrollContentBackground(.hidden)
        .cosmicScreen()
        .navigationTitle("Achievements")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        AchievementsView()
            .environmentObject(GameStore())
    }
}
