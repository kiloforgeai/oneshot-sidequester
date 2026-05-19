import SwiftUI

struct QuestCardView: View {
    let title: String
    let blurb: String
    let emoji: String
    let difficulty: Int
    let auraReward: Int
    let category: String

    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: DS.Spacing.m) {
                HStack {
                    Text(emoji).font(.system(size: 40))
                        .frame(width: 56, height: 56)
                        .background(
                            Circle().fill(DS.Palette.midnight)
                                .overlay(Circle().strokeBorder(DS.Palette.aura.opacity(0.4), lineWidth: 1))
                        )
                    Spacer()
                    AuraBadge(points: auraReward, size: .small)
                }

                VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                    Text(category.uppercased())
                        .font(.questCaption())
                        .foregroundStyle(DS.Palette.auraSoft)
                        .tracking(2)
                    Text(title)
                        .font(.questHeadline())
                        .foregroundStyle(DS.Palette.textPrimary)
                        .lineLimit(2)
                    Text(blurb)
                        .font(.questBody())
                        .foregroundStyle(DS.Palette.textSecondary)
                        .lineLimit(3)
                }

                HStack(spacing: DS.Spacing.s) {
                    DifficultyDots(level: difficulty)
                    Spacer()
                    Text("Accept →")
                        .font(.questCaption())
                        .foregroundStyle(DS.Palette.aura)
                }
            }
        }
    }
}

struct DifficultyDots: View {
    let level: Int
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .fill(i < level ? DS.Palette.gold : DS.Palette.stroke)
                    .frame(width: 8, height: 8)
            }
            Text(label).font(.questCaption()).foregroundStyle(DS.Palette.textSecondary)
        }
    }
    private var label: String {
        switch level {
        case 1: return "easy"
        case 2: return "spicy"
        default: return "epic"
        }
    }
}
