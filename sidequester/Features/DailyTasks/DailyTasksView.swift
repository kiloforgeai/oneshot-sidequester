import SwiftUI
import SwiftData

struct DailyTasksView: View {
    @Query private var profiles: [UserProfile]
    @State private var selectedQuest: Quest?

    private var quests: [Quest] { QuestCatalog.dailySelection() }
    private var user: UserProfile? { profiles.first }

    var body: some View {
        ZStack {
            AppBackground()
            ScrollView {
                VStack(spacing: DS.Spacing.l) {
                    headerCard
                        .padding(.horizontal, DS.Spacing.l)
                        .padding(.top, DS.Spacing.s)

                    SectionHeader(title: "Today's quests", subtitle: "Pick one. Or do them all. The lore is yours.")
                        .padding(.horizontal, DS.Spacing.l)

                    LazyVStack(spacing: DS.Spacing.l) {
                        ForEach(quests) { quest in
                            Button { selectedQuest = quest } label: {
                                QuestCardView(
                                    title: quest.title,
                                    blurb: quest.blurb,
                                    emoji: quest.emoji,
                                    difficulty: quest.difficulty,
                                    auraReward: quest.auraReward,
                                    category: quest.category
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, DS.Spacing.l)
                    .padding(.bottom, DS.Spacing.xxl)
                }
            }
        }
        .sheet(item: $selectedQuest) { q in
            QuestDetailView(quest: q)
        }
    }

    private var headerCard: some View {
        GlassCard {
            HStack(alignment: .center, spacing: DS.Spacing.l) {
                VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                    Text("good \(timeOfDay)")
                        .font(.questCaption())
                        .foregroundStyle(DS.Palette.auraSoft)
                        .tracking(2)
                    Text(user?.username ?? "wanderer")
                        .font(.questTitle())
                        .foregroundStyle(DS.Palette.textPrimary)
                    AuraBadge(points: user?.totalAura ?? 0, size: .small)
                }
                Spacer()
                StreakFlame(days: user?.streakDays ?? 0)
            }
        }
    }

    private var timeOfDay: String {
        let h = Calendar.current.component(.hour, from: .now)
        switch h {
        case 5..<12: return "morning"
        case 12..<17: return "afternoon"
        case 17..<22: return "evening"
        default: return "night"
        }
    }
}
