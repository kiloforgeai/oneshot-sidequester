import SwiftUI
import SwiftData

@main
struct sidequesterApp: App {
    @State private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(appState)
                .preferredColorScheme(.dark)
        }
        .modelContainer(for: [
            UserProfile.self,
            QuestCompletion.self,
            CommunityPost.self,
            PostReply.self,
            QuizAnswer.self
        ])
    }
}
