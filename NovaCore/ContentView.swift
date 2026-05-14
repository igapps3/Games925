import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: GameStore

    var body: some View {
        ZStack(alignment: .top) {
            TabView {
                ClickerView()
                    .tabItem {
                        Label("Clicker", systemImage: "hand.tap.fill")
                    }

                Game2048View()
                    .tabItem {
                        Label("2048", systemImage: "square.grid.3x3.fill")
                    }

                BaseView()
                    .tabItem {
                        Label("Base", systemImage: "building.2.fill")
                    }

                CollectionView()
                    .tabItem {
                        Label("Collection", systemImage: "star.fill")
                    }

                SettingsView()
                    .tabItem {
                        Label("Settings", systemImage: "gearshape.fill")
                    }
            }
            .tint(Theme.accent)

            ToastBanner(message: store.achievementToast, systemImage: store.achievementToastSF)
                .padding(.top, 52)
                .allowsHitTesting(false)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(GameStore())
}
