import SwiftUI
import SwiftData
import Charts

struct ProgressTabView: View {
    @Query private var profiles: [UserProfile]
    @Query(sort: [SortDescriptor(\QuestCompletion.validatedAt, order: .reverse)])
    private var completions: [QuestCompletion]

    private var user: UserProfile? { profiles.first }
    private var successful: [QuestCompletion] { completions.filter { $0.success } }

    var body: some View {
        ZStack {
            AppBackground()
            ScrollView {
                VStack(spacing: DS.Spacing.l) {
                    totalCard
                    streakCard
                    chartCard
                    recentCard
                }
                .padding(DS.Spacing.l)
            }
        }
    }

    private var totalCard: some View {
        GlassCard {
            VStack(spacing: DS.Spacing.s) {
                Text("TOTAL AURA")
                    .font(.questCaption()).tracking(3)
                    .foregroundStyle(DS.Palette.auraSoft)
                Text("\(user?.totalAura ?? 0)")
                    .font(.system(size: 72, weight: .heavy, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(colors: [DS.Palette.gold, DS.Palette.aura], startPoint: .top, endPoint: .bottom)
                    )
                    .auraGlow(color: DS.Palette.gold, radius: 24)
                    .contentTransition(.numericText())
                    .animation(.spring(), value: user?.totalAura)
                Text("from \(successful.count) quests completed")
                    .font(.questCaption())
                    .foregroundStyle(DS.Palette.textSecondary)
            }
            .frame(maxWidth: .infinity)
        }
    }

    private var streakCard: some View {
        GlassCard {
            HStack {
                StreakFlame(days: user?.streakDays ?? 0)
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text("KEEP IT LIT")
                        .font(.questCaption()).tracking(2)
                        .foregroundStyle(DS.Palette.gold)
                    Text("complete a quest today")
                        .font(.questCaption())
                        .foregroundStyle(DS.Palette.textSecondary)
                }
            }
        }
    }

    private var chartCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: DS.Spacing.m) {
                Text("Last 14 days").font(.questHeadline())
                    .foregroundStyle(DS.Palette.textPrimary)
                Chart(dailyAura, id: \.day) { item in
                    BarMark(
                        x: .value("Day", item.day, unit: .day),
                        y: .value("Aura", item.aura)
                    )
                    .foregroundStyle(
                        LinearGradient(colors: [DS.Palette.aura, DS.Palette.gold], startPoint: .bottom, endPoint: .top)
                    )
                    .cornerRadius(4)
                }
                .frame(height: 180)
                .chartXAxis {
                    AxisMarks(values: .stride(by: .day, count: 3)) { _ in
                        AxisValueLabel(format: .dateTime.day(), centered: true)
                            .foregroundStyle(DS.Palette.textSecondary)
                    }
                }
                .chartYAxis {
                    AxisMarks { _ in
                        AxisGridLine().foregroundStyle(DS.Palette.stroke)
                        AxisValueLabel().foregroundStyle(DS.Palette.textSecondary)
                    }
                }
            }
        }
    }

    private var recentCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: DS.Spacing.m) {
                Text("Lore log").font(.questHeadline())
                    .foregroundStyle(DS.Palette.textPrimary)
                if successful.isEmpty {
                    EmptyStateView(icon: "sparkles", title: "No lore yet", message: "Complete a quest to start your log.")
                } else {
                    ForEach(successful.prefix(8)) { c in
                        HStack(spacing: DS.Spacing.m) {
                            if let data = c.photoData, let img = UIImage(data: data) {
                                Image(uiImage: img)
                                    .resizable().scaledToFill()
                                    .frame(width: 48, height: 48)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                            } else {
                                Image(systemName: "sparkles")
                                    .frame(width: 48, height: 48)
                                    .background(DS.Palette.aura.opacity(0.15))
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .foregroundStyle(DS.Palette.aura)
                            }
                            VStack(alignment: .leading, spacing: 2) {
                                Text(c.questTitle)
                                    .font(.questBody())
                                    .foregroundStyle(DS.Palette.textPrimary)
                                    .lineLimit(1)
                                Text(c.validatedAt, style: .relative)
                                    .font(.questCaption())
                                    .foregroundStyle(DS.Palette.textSecondary)
                            }
                            Spacer()
                            Text("+\(c.auraEarned)")
                                .font(.questHeadline())
                                .foregroundStyle(DS.Palette.gold)
                        }
                    }
                }
            }
        }
    }

    private var dailyAura: [(day: Date, aura: Int)] {
        let cal = Calendar.current
        let today = cal.startOfDay(for: .now)
        var buckets: [Date: Int] = [:]
        for i in 0..<14 {
            if let d = cal.date(byAdding: .day, value: -i, to: today) {
                buckets[d] = 0
            }
        }
        for c in successful {
            let day = cal.startOfDay(for: c.validatedAt)
            if buckets[day] != nil {
                buckets[day, default: 0] += c.auraEarned
            }
        }
        return buckets.keys.sorted().map { (day: $0, aura: buckets[$0] ?? 0) }
    }
}
