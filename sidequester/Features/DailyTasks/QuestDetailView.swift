import SwiftUI

struct QuestDetailView: View {
    let quest: Quest
    @Environment(\.dismiss) private var dismiss
    @State private var showCompletion: Bool = false

    var body: some View {
        ZStack {
            AppBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: DS.Spacing.l) {
                    HStack {
                        Text(quest.emoji).font(.system(size: 72))
                        Spacer()
                        AuraBadge(points: quest.auraReward, size: .medium)
                    }

                    VStack(alignment: .leading, spacing: DS.Spacing.s) {
                        Text(quest.category.uppercased())
                            .font(.questCaption()).tracking(2)
                            .foregroundStyle(DS.Palette.auraSoft)
                        Text(quest.title).font(.questTitle())
                            .foregroundStyle(DS.Palette.textPrimary)
                        DifficultyDots(level: quest.difficulty)
                    }

                    Text(quest.blurb)
                        .font(.questBody())
                        .foregroundStyle(DS.Palette.textPrimary)

                    GlassCard {
                        VStack(alignment: .leading, spacing: DS.Spacing.s) {
                            Label("How it works", systemImage: "info.circle")
                                .font(.questHeadline())
                                .foregroundStyle(DS.Palette.aura)
                            Text("Complete the quest, then snap a photo of the proof. Claude reviews it and grants aura if it's the real deal.")
                                .font(.questBody())
                                .foregroundStyle(DS.Palette.textSecondary)
                        }
                    }

                    Spacer(minLength: DS.Spacing.l)

                    PrimaryButton(title: "Accept this quest", icon: "sparkles") {
                        showCompletion = true
                    }
                    SecondaryButton(title: "Not today", icon: "arrow.down") { dismiss() }
                }
                .padding(DS.Spacing.xl)
            }
        }
        .presentationDetents([.large])
        .fullScreenCover(isPresented: $showCompletion) {
            CompletionFlowView(quest: quest) {
                showCompletion = false
                dismiss()
            }
        }
    }
}
