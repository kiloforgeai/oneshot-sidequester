import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            DailyTasksView()
                .tabItem { Label("Quests", systemImage: "sparkles") }

            ProgressTabView()
                .tabItem { Label("Aura", systemImage: "chart.line.uptrend.xyaxis") }

            CommunityFeedView()
                .tabItem { Label("Lore", systemImage: "bubble.left.and.bubble.right.fill") }

            ProfileView()
                .tabItem { Label("Me", systemImage: "person.crop.circle.fill") }
        }
        .tint(DS.Palette.aura)
    }
}
