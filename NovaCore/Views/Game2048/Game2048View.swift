import SwiftUI

struct Game2048View: View {
    @EnvironmentObject private var store: GameStore

    private var vm: Game2048ViewModel { Game2048ViewModel(store: store) }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                scoreRow
                grid
                    .gesture(swipeGesture)
                controls
                Spacer(minLength: 0)
            }
            .padding()
            .cosmicScreen()
            .navigationTitle("2048")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var scoreRow: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Score")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
                Text("\(vm.score)")
                    .font(.title2.monospacedDigit().weight(.bold))
                    .foregroundStyle(.white)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                Text("Crystals (wallet)")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
                Text("\(store.player.crystals)")
                    .font(.title2.monospacedDigit().weight(.bold))
                    .foregroundStyle(Theme.gold)
            }
        }
        .padding()
        .background(Theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var grid: some View {
        let g = vm.grid
        return VStack(spacing: 8) {
            ForEach(0 ..< Game2048State.size, id: \.self) { r in
                HStack(spacing: 8) {
                    ForEach(0 ..< Game2048State.size, id: \.self) { c in
                        TileView(value: g[r][c])
                    }
                }
            }
        }
        .padding(12)
        .background(Color.black.opacity(0.25), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private var controls: some View {
        VStack(spacing: 12) {
            if vm.gameOver {
                Text("Game Over")
                    .font(.headline)
                    .foregroundStyle(.orange)
            }
            Button {
                store.startNew2048Game()
            } label: {
                Label("New Game", systemImage: "arrow.clockwise.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(Theme.accent)
        }
    }

    private var swipeGesture: some Gesture {
        DragGesture(minimumDistance: 24, coordinateSpace: .local)
            .onEnded { value in
                let dx = value.translation.width
                let dy = value.translation.height
                if abs(dx) > abs(dy) {
                    store.move2048(dx > 0 ? .right : .left)
                } else {
                    store.move2048(dy > 0 ? .down : .up)
                }
            }
    }
}

#Preview {
    Game2048View()
        .environmentObject(GameStore())
}
