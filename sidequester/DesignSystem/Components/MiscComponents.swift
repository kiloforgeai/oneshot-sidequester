import SwiftUI

struct SectionHeader: View {
    let title: String
    var subtitle: String? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.questTitle())
                .foregroundStyle(DS.Palette.textPrimary)
            if let subtitle {
                Text(subtitle)
                    .font(.questCaption())
                    .foregroundStyle(DS.Palette.textSecondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    var body: some View {
        VStack(spacing: DS.Spacing.m) {
            Image(systemName: icon)
                .font(.system(size: 48))
                .foregroundStyle(DS.Palette.auraSoft)
            Text(title)
                .font(.questHeadline())
                .foregroundStyle(DS.Palette.textPrimary)
            Text(message)
                .font(.questBody())
                .foregroundStyle(DS.Palette.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(DS.Spacing.xl)
        .frame(maxWidth: .infinity)
    }
}

struct ProgressRing: View {
    let progress: Double
    var size: CGFloat = 80
    var lineWidth: CGFloat = 8

    var body: some View {
        ZStack {
            Circle()
                .stroke(DS.Palette.stroke, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: max(0.0001, min(progress, 1)))
                .stroke(
                    LinearGradient(
                        colors: [DS.Palette.aura, DS.Palette.gold],
                        startPoint: .top,
                        endPoint: .bottom
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut, value: progress)
            Text("\(Int(progress * 100))%")
                .font(.questHeadline())
                .foregroundStyle(DS.Palette.textPrimary)
        }
        .frame(width: size, height: size)
    }
}

struct Tag: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.questCaption())
            .foregroundStyle(DS.Palette.textPrimary)
            .padding(.horizontal, DS.Spacing.s)
            .padding(.vertical, 4)
            .background(
                Capsule().fill(DS.Palette.aura.opacity(0.18))
                    .overlay(Capsule().strokeBorder(DS.Palette.aura.opacity(0.4), lineWidth: 1))
            )
    }
}
