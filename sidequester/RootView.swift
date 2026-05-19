import SwiftUI
import SwiftData

struct RootView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.modelContext) private var context
    @Query private var profiles: [UserProfile]
    @Query private var posts: [CommunityPost]

    #if DEBUG
    @State private var showDeveloperMenu = false
    #endif

    var body: some View {
        ZStack {
            AppBackground()
            content
                .transition(.opacity.combined(with: .move(edge: .trailing)))
                .animation(.easeInOut(duration: 0.4), value: appState.onboardingStep)

            #if DEBUG
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    DeveloperMenuButton(isPresented: $showDeveloperMenu)
                        .padding(.trailing, DS.Spacing.l)
                        .padding(.bottom, DS.Spacing.xxxl + DS.Spacing.xl)
                }
            }
            #endif
        }
        .onAppear { bootstrap() }
        #if DEBUG
        .sheet(isPresented: $showDeveloperMenu) {
            DeveloperMenuView()
                .environment(appState)
        }
        #endif
    }

    @ViewBuilder
    private var content: some View {
        switch appState.onboardingStep {
        case .intro: IntroVideoView()
        case .quiz: OnboardingFlowView()
        case .paywall: PaywallView()
        case .main: MainTabView()
        }
    }

    private func bootstrap() {
        if profiles.isEmpty {
            context.insert(UserProfile())
        }
        if posts.isEmpty {
            for seed in CommunitySeed.posts {
                let post = CommunityPost(
                    authorName: seed.author,
                    authorAvatarSeed: seed.avatar,
                    body: seed.body,
                    createdAt: Date().addingTimeInterval(-Double(seed.hoursAgo) * 3600),
                    likes: seed.likes
                )
                context.insert(post)
                for reply in seed.replies {
                    let r = PostReply(
                        authorName: reply.author,
                        authorAvatarSeed: reply.avatar,
                        body: reply.body,
                        createdAt: Date().addingTimeInterval(-Double(reply.hoursAgo) * 3600),
                        parent: post
                    )
                    context.insert(r)
                }
            }
        }
    }
}
