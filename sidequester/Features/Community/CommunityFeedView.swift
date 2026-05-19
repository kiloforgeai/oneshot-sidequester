import SwiftUI
import SwiftData

struct CommunityFeedView: View {
    @Query(sort: [SortDescriptor(\CommunityPost.createdAt, order: .reverse)])
    private var posts: [CommunityPost]
    @State private var composing: Bool = false
    @State private var selectedPost: CommunityPost?

    var body: some View {
        ZStack {
            AppBackground()
            ScrollView {
                LazyVStack(spacing: DS.Spacing.l) {
                    SectionHeader(title: "Lore", subtitle: "What the questers are saying.")
                        .padding(.horizontal, DS.Spacing.l)
                        .padding(.top, DS.Spacing.s)

                    ForEach(posts) { post in
                        Button { selectedPost = post } label: {
                            PostRow(post: post, isDetail: false)
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal, DS.Spacing.l)
                    }
                }
                .padding(.bottom, 100)
            }

            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button { composing = true } label: {
                        Image(systemName: "square.and.pencil")
                            .font(.title2)
                            .foregroundStyle(.white)
                            .frame(width: 60, height: 60)
                            .background(
                                LinearGradient(colors: [DS.Palette.aura, DS.Palette.auraSoft], startPoint: .top, endPoint: .bottom)
                            )
                            .clipShape(Circle())
                            .auraGlow(radius: 22)
                    }
                    .padding(.trailing, DS.Spacing.l)
                    .padding(.bottom, DS.Spacing.l)
                }
            }
        }
        .sheet(isPresented: $composing) { PostComposerView() }
        .sheet(item: $selectedPost) { post in
            PostDetailView(post: post)
        }
    }
}

struct PostRow: View {
    let post: CommunityPost
    let isDetail: Bool

    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: DS.Spacing.s) {
                HStack {
                    Text(post.authorAvatarSeed)
                        .font(.system(size: 24))
                        .frame(width: 40, height: 40)
                        .background(Circle().fill(DS.Palette.midnight))
                    VStack(alignment: .leading, spacing: 0) {
                        Text("@\(post.authorName)")
                            .font(.questHeadline())
                            .foregroundStyle(DS.Palette.textPrimary)
                        Text(post.createdAt, style: .relative)
                            .font(.questCaption())
                            .foregroundStyle(DS.Palette.textSecondary)
                    }
                    Spacer()
                }

                Text(post.body)
                    .font(.questBody())
                    .foregroundStyle(DS.Palette.textPrimary)
                    .multilineTextAlignment(.leading)

                HStack(spacing: DS.Spacing.l) {
                    Label("\(post.likes)", systemImage: "heart")
                    Label("\(post.replies.count)", systemImage: "bubble.left")
                    Spacer()
                }
                .font(.questCaption())
                .foregroundStyle(DS.Palette.textSecondary)
            }
        }
    }
}
