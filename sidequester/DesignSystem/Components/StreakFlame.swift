import SwiftUI

struct StreakFlame: View {
    let days: Int
    @State private var flicker: Bool = false

    var body: some View {
        HStack(spacing: DS.Spacing.s) {
            Image(systemName: "flame.fill")
                .font(.system(size: 28))
                .foregroundStyle(
                    LinearGradient(
                        colors: [DS.Palette.gold, DS.Palette.danger],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .scaleEffect(flicker ? 1.08 : 0.96)
                .auraGlow(color: DS.Palette.gold, radius: 14)
                .onAppear {
                    withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                        flicker.toggle()
                    }
                }
            VStack(alignment: .leading, spacing: 0) {
                Text("\(days)")
                    .font(.questTitle())
                    .foregroundStyle(DS.Palette.textPrimary)
                Text("day streak")
                    .font(.questCaption())
                    .foregroundStyle(DS.Palette.textSecondary)
            }
        }
    }
}
