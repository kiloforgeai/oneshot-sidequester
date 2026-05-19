import SwiftUI

struct AuraBadge: View {
    let points: Int
    var size: Size = .medium

    enum Size { case small, medium, large }

    private var font: Font {
        switch size {
        case .small: return .questCaption()
        case .medium: return .questHeadline()
        case .large: return .questTitle()
        }
    }

    private var paddingH: CGFloat {
        switch size {
        case .small: return DS.Spacing.s
        case .medium: return DS.Spacing.m
        case .large: return DS.Spacing.l
        }
    }

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "sparkles")
            Text("\(points)")
            Text("aura").opacity(0.85)
        }
        .font(font)
        .foregroundStyle(DS.Palette.midnightDeep)
        .padding(.horizontal, paddingH)
        .padding(.vertical, paddingH / 2)
        .background(
            Capsule(style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [DS.Palette.gold, Color(hex: 0xFFE39A)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .auraGlow(color: DS.Palette.gold, radius: 12)
    }
}
