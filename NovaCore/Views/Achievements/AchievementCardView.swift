import SwiftUI

struct AchievementCardView: View {
    let achievement: Achievement

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            ZStack {
                Circle()
                    .fill(achievement.isUnlocked ? Theme.accent.opacity(0.25) : Color.white.opacity(0.08))
                    .frame(width: 48, height: 48)
                Text(achievement.emoji)
                    .font(.title2)
            }
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(achievement.title)
                        .font(.headline)
                        .foregroundStyle(.white)
                    Spacer()
                    Image(systemName: achievement.sfSymbol)
                        .foregroundStyle(achievement.isUnlocked ? Theme.accent : .white.opacity(0.35))
                }
                Text(achievement.description)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
            }
            Spacer(minLength: 0)
            Image(systemName: achievement.isUnlocked ? "checkmark.seal.fill" : "lock.fill")
                .foregroundStyle(achievement.isUnlocked ? Color.green : .white.opacity(0.35))
        }
        .padding(.vertical, 6)
    }
}
