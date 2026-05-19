import SwiftUI
import SwiftData

struct PostDetailView: View {
    @Bindable var post: CommunityPost
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Query private var profiles: [UserProfile]
    @State private var replyText: String = ""

    var body: some View {
        ZStack {
            AppBackground()
            VStack(spacing: 0) {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark").padding(10)
                            .background(Circle().fill(DS.Palette.mist))
                            .foregroundStyle(DS.Palette.textPrimary)
                    }
                    Spacer()
                    Text("Thread").font(.questHeadline())
                        .foregroundStyle(DS.Palette.textPrimary)
                    Spacer()
                    Color.clear.frame(width: 40)
                }
                .padding(DS.Spacing.l)

                ScrollView {
                    VStack(spacing: DS.Spacing.l) {
                        PostRow(post: post, isDetail: true)
                            .padding(.horizontal, DS.Spacing.l)

                        if !post.replies.isEmpty {
                            HStack {
                                Text("\(post.replies.count) replies")
                                    .font(.questCaption()).tracking(2)
                                    .foregroundStyle(DS.Palette.auraSoft)
                                Spacer()
                            }
                            .padding(.horizontal, DS.Spacing.xl)
                        }

                        ForEach(post.replies.sorted(by: { $0.createdAt < $1.createdAt })) { reply in
                            ReplyRow(reply: reply)
                                .padding(.horizontal, DS.Spacing.l)
                        }
                    }
                    .padding(.bottom, 80)
                }

                replyComposer
            }
        }
    }

    private var replyComposer: some View {
        HStack(spacing: DS.Spacing.s) {
            TextField("", text: $replyText, prompt: Text("post your reply").foregroundStyle(DS.Palette.textSecondary))
                .textFieldStyle(.plain)
                .padding(DS.Spacing.m)
                .background(RoundedRectangle(cornerRadius: DS.Radius.pill).fill(DS.Palette.mist))
                .foregroundStyle(DS.Palette.textPrimary)

            Button {
                postReply()
            } label: {
                Image(systemName: "arrow.up")
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(Circle().fill(DS.Palette.aura))
            }
            .disabled(replyText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding(DS.Spacing.l)
        .background(.ultraThinMaterial)
    }

    private func postReply() {
        let user = profiles.first
        let r = PostReply(
            authorName: user?.username ?? "wanderer",
            authorAvatarSeed: "🪐",
            body: replyText.trimmingCharacters(in: .whitespacesAndNewlines),
            parent: post
        )
        context.insert(r)
        replyText = ""
    }
}

struct ReplyRow: View {
    let reply: PostReply
    var body: some View {
        HStack(alignment: .top, spacing: DS.Spacing.m) {
            Text(reply.authorAvatarSeed)
                .font(.system(size: 20))
                .frame(width: 32, height: 32)
                .background(Circle().fill(DS.Palette.midnight))
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: DS.Spacing.s) {
                    Text("@\(reply.authorName)").font(.questCaption()).foregroundStyle(DS.Palette.textPrimary)
                    Text(reply.createdAt, style: .relative).font(.questCaption()).foregroundStyle(DS.Palette.textSecondary)
                }
                Text(reply.body)
                    .font(.questBody())
                    .foregroundStyle(DS.Palette.textPrimary)
            }
            Spacer()
        }
        .padding(DS.Spacing.m)
        .background(
            RoundedRectangle(cornerRadius: DS.Radius.card)
                .fill(DS.Palette.mist.opacity(0.6))
                .overlay(RoundedRectangle(cornerRadius: DS.Radius.card).strokeBorder(DS.Palette.stroke, lineWidth: 1))
        )
    }
}
