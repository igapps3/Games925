import SwiftUI

struct StatisticsView: View {
    @EnvironmentObject private var store: GameStore

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                summaryCard
                activityOverviewChart

                HStack(alignment: .top, spacing: 12) {
                    CircularProgressView(
                        title: "Resources (to 50k)",
                        value: Double(min(store.statistics.totalResourcesEarned, 50_000)),
                        max: 50_000
                    )
                    CircularProgressView(
                        title: "Crystals (to 2k)",
                        value: Double(min(store.statistics.totalCrystalsEarned, 2_000)),
                        max: 2_000
                    )
                }

                ProgressBarView(
                    title: "2048 games played",
                    value: Double(store.statistics.gamesPlayed),
                    max: 25
                )

                BarChartView(
                    title: "Highest tile vs milestones",
                    entries: [
                        BarChartEntry(label: "Now", value: Double(store.statistics.highestTile)),
                        BarChartEntry(label: "256", value: 256),
                        BarChartEntry(label: "512", value: 512),
                        BarChartEntry(label: "1024", value: 1024)
                    ],
                    maxValue: 2048
                )

                mergesRow
            }
            .padding()
        }
        .cosmicScreen()
        .navigationTitle("Statistics")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var activityOverviewChart: some View {
        let taps = Double(store.statistics.totalTaps)
        let res = Double(store.statistics.totalResourcesEarned)
        let cry = Double(store.statistics.totalCrystalsEarned)
        let games = Double(store.statistics.gamesPlayed)
        let overviewMax = max(100, taps, res / 50, cry * 80, games * 400)
        return BarChartView(
            title: "Activity overview (normalized)",
            entries: [
                BarChartEntry(label: "Taps", value: taps),
                BarChartEntry(label: "Res/50", value: min(res / 50, overviewMax)),
                BarChartEntry(label: "Cry×80", value: min(cry * 80, overviewMax)),
                BarChartEntry(label: "Games×400", value: min(games * 400, overviewMax))
            ],
            maxValue: overviewMax
        )
    }

    private var summaryCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Lifetime totals")
                .font(.headline)
                .foregroundStyle(.white)
            statLine(icon: "hand.tap.fill", title: "Total taps", value: "\(store.statistics.totalTaps)")
            statLine(icon: "diamond.fill", title: "Resources earned", value: "\(store.statistics.totalResourcesEarned)")
            statLine(icon: "sparkle", title: "Crystals earned", value: "\(store.statistics.totalCrystalsEarned)")
            statLine(icon: "gamecontroller.fill", title: "2048 games played", value: "\(store.statistics.gamesPlayed)")
            statLine(icon: "square.grid.3x3.fill", title: "Highest tile", value: "\(store.statistics.highestTile)")
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private func statLine(icon: String, title: String, value: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(Theme.accent)
                .frame(width: 24)
            Text(title)
                .foregroundStyle(.white.opacity(0.85))
            Spacer()
            Text(value)
                .font(.subheadline.monospacedDigit().weight(.semibold))
                .foregroundStyle(Theme.gold)
        }
    }

    private var mergesRow: some View {
        HStack {
            Image(systemName: "square.stack.3d.up.fill")
                .foregroundStyle(Theme.accent)
            Text("Total 2048 merges")
                .foregroundStyle(.white)
            Spacer()
            Text("\(store.statistics.total2048Merges)")
                .font(.headline.monospacedDigit())
                .foregroundStyle(Theme.gold)
        }
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        StatisticsView()
            .environmentObject(GameStore())
    }
}
