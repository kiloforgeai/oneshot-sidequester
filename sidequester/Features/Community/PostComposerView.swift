import SwiftUI
import SwiftData

struct PostComposerView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Query private var profiles: [UserProfile]
    @State private var text: String = ""

    private let limit: Int = 280

    var body: some View {
        ZStack {
            AppBackground()
            VStack(alignment: .leading, spacing: DS.Spacing.l) {
                HStack {
                    Button("Cancel") { dismiss() }
                        .foregroundStyle(DS.Palette.textSecondary)
                    Spacer()
                    Button {
                        post()
                    } label: {
                        Text("Post")
                            .font(.questHeadline())
                            .foregroundStyle(.white)
                            .padding(.horizontal, DS.Spacing.l)
                            .padding(.vertical, DS.Spacing.s)
                            .background(Capsule().fill(DS.Palette.aura))
                    }
                    .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                .padding(.horizontal, DS.Spacing.l)
                .padding(.top, DS.Spacing.l)

                ZStack(alignment: .topLeading) {
                    if text.isEmpty {
                        Text("share a quest, share a thought...")
                            .foregroundStyle(DS.Palette.textSecondary)
                            .padding(.horizontal, DS.Spacing.l + 4)
                            .padding(.top, DS.Spacing.l + 8)
                    }
                    TextEditor(text: $text)
                        .scrollContentBackground(.hidden)
                        .padding(DS.Spacing.l)
                        .font(.questBody())
                        .foregroundStyle(DS.Palette.textPrimary)
                }
                .frame(maxHeight: .infinity)

                HStack {
                    Spacer()
                    Text("\(limit - text.count)")
                        .font(.questCaption())
                        .foregroundStyle(text.count > limit ? DS.Palette.danger : DS.Palette.textSecondary)
                }
                .padding(.horizontal, DS.Spacing.l)
                .padding(.bottom, DS.Spacing.l)
            }
        }
    }

    private func post() {
        let user = profiles.first
        let p = CommunityPost(
            authorName: user?.username ?? "wanderer",
            authorAvatarSeed: "🪐",
            body: String(text.prefix(limit))
        )
        context.insert(p)
        dismiss()
    }
}
