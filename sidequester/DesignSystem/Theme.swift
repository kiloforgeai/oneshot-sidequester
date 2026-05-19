import SwiftUI

struct AppBackground: View {
    var body: some View {
        ZStack {
            DS.Palette.midnight.ignoresSafeArea()
            RadialGradient(
                colors: [DS.Palette.aura.opacity(0.35), .clear],
                center: .topLeading,
                startRadius: 20,
                endRadius: 480
            )
            .ignoresSafeArea()
            RadialGradient(
                colors: [DS.Palette.gold.opacity(0.18), .clear],
                center: .bottomTrailing,
                startRadius: 20,
                endRadius: 520
            )
            .ignoresSafeArea()
        }
    }
}

struct GlassCard<Content: View>: View {
    var padding: CGFloat = DS.Spacing.l
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: DS.Radius.card, style: .continuous)
                    .fill(DS.Palette.mist)
                    .overlay(
                        RoundedRectangle(cornerRadius: DS.Radius.card, style: .continuous)
                            .strokeBorder(DS.Palette.stroke, lineWidth: 1)
                    )
            )
            .shadow(color: DS.Palette.aura.opacity(0.18), radius: 18, y: 8)
    }
}

struct AuraGlow: ViewModifier {
    var color: Color = DS.Palette.aura
    var radius: CGFloat = 18
    func body(content: Content) -> some View {
        content.shadow(color: color.opacity(0.6), radius: radius, y: 0)
    }
}

extension View {
    func auraGlow(color: Color = DS.Palette.aura, radius: CGFloat = 18) -> some View {
        modifier(AuraGlow(color: color, radius: radius))
    }
}
