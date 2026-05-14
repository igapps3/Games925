import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var store: GameStore
    @State private var showResetConfirm = false
    @State private var showPrivacy = false
    @State private var showTerms = false
    @State private var showHowToUse = false

    private let privacy = URL(string: "https://www.termsfeed.com/live/1256d717-7a2a-453a-ae8a-97133d54c47c")!
    private let terms = URL(string: "https://www.termsfeed.com/live/b02ace3d-ad0f-4aca-8d67-d5d8bb986936")!

    var body: some View {
        NavigationStack {
            List {
//                Section {
//                    Button {
//                        store.applyDemoData()
//                    } label: {
//                        Label("Add Demo Data", systemImage: "wand.and.stars")
//                    }
//
//                    Button(role: .destructive) {
//                        showResetConfirm = true
//                    } label: {
//                        Label("Delete Demo Data", systemImage: "trash")
//                    }
//                } header: {
//                    Text("Data")
//                }

                Section {
                    Button {
                        showHowToUse = true
                    } label: {
                        Label("How to use", systemImage: "questionmark.circle.fill")
                    }

                    NavigationLink {
                        StatisticsView()
                    } label: {
                        Label("Statistics", systemImage: "chart.bar.fill")
                    }

                    NavigationLink {
                        AchievementsView()
                    } label: {
                        Label("Achievements", systemImage: "trophy.fill")
                    }
                } header: {
                    Text("Progress")
                }

                Section {
                    Button {
                        showPrivacy = true
                    } label: {
                        Label("Privacy", systemImage: "hand.raised.fill")
                    }

                    Button {
                        showTerms = true
                    } label: {
                        Label("Terms", systemImage: "doc.text.fill")
                    }
                } header: {
                    Text("Legal")
                }
            }
            .scrollContentBackground(.hidden)
            .cosmicScreen()
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Reset all data?", isPresented: $showResetConfirm) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) {
                    store.resetAllData()
                }
            } message: {
                Text("This removes all progress, currencies, unlocks, and achievements progress.")
            }
            .sheet(isPresented: $showPrivacy) {
                NavigationStack {
                    WebView(url: privacy)
                        .ignoresSafeArea()
                        .navigationTitle("Privacy")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            ToolbarItem(placement: .cancellationAction) {
                                Button("Done") { showPrivacy = false }
                            }
                        }
                }
            }
            .sheet(isPresented: $showTerms) {
                NavigationStack {
                    WebView(url: terms)
                        .ignoresSafeArea()
                        .navigationTitle("Terms")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            ToolbarItem(placement: .cancellationAction) {
                                Button("Done") { showTerms = false }
                            }
                        }
                }
            }
            .fullScreenCover(isPresented: $showHowToUse) {
                OnboardingView(replayMode: true, hasCompletedOnboarding: .constant(true)) {
                    showHowToUse = false
                }
            }
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(GameStore())
}
