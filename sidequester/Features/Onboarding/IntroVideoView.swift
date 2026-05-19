import SwiftUI

struct IntroVideoView: View {
    @Environment(AppState.self) private var appState
    @State private var lineIndex: Int = 0
    @State private var canSkip: Bool = false

    private let lines: [String] = [
        "Stop scrolling.",
        "Start questing.",
        "Build your lore.",
        "Welcome to Sidequester."
    ]

    var body: some View {
        ZStack {
            AppBackground()

            // Animated particle field
            TimelineView(.animation) { ctx in
                Canvas { context, size in
                    let t = ctx.date.timeIntervalSinceReferenceDate
                    for i in 0..<60 {
                        let x = (CGFloat(i) * 67).truncatingRemainder(dividingBy: size.width)
                        let y = (CGFloat(i) * 113 + CGFloat(t * 30)).truncatingRemainder(dividingBy: size.height)
                        let alpha = 0.3 + 0.4 * sin(t + Double(i))
                        let rect = CGRect(x: x, y: y, width: 3, height: 3)
                        context.fill(
                            Path(ellipseIn: rect),
                            with: .color(DS.Palette.auraSoft.opacity(alpha))
                        )
                    }
                }
            }
            .ignoresSafeArea()

            VStack {
                Spacer()
                VStack(spacing: DS.Spacing.l) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 60))
                        .foregroundStyle(DS.Palette.gold)
                        .auraGlow(color: DS.Palette.gold, radius: 24)

                    Text(lines[lineIndex])
                        .font(.questDisplay())
                        .foregroundStyle(DS.Palette.textPrimary)
                        .multilineTextAlignment(.center)
                        .id(lineIndex)
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
                .padding(.horizontal, DS.Spacing.xl)
                Spacer()

                if canSkip {
                    PrimaryButton(title: "Begin your quest", icon: "arrow.right") {
                        withAnimation { appState.onboardingStep = .quiz }
                    }
                    .padding(.horizontal, DS.Spacing.xl)
                    .padding(.bottom, DS.Spacing.xl)
                    .transition(.opacity)
                }
            }
        }
        .task { await advance() }
    }

    private func advance() async {
        for i in 1..<lines.count {
            try? await Task.sleep(nanoseconds: 1_800_000_000)
            withAnimation { lineIndex = i }
        }
        try? await Task.sleep(nanoseconds: 700_000_000)
        withAnimation { canSkip = true }
    }
}
