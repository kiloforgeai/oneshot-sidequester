import SwiftUI

struct ReferralView: View {
    @Environment(\.dismiss) private var dismiss
    private let inviteMessage = "join me on Sidequester. stop scrolling, start questing. https://sidequester.app"

    var body: some View {
        ZStack {
            AppBackground()
            VStack(spacing: DS.Spacing.l) {
                HStack {
                    Button("Done") { dismiss() }.foregroundStyle(DS.Palette.aura)
                    Spacer()
                }

                Image(systemName: "person.2.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(DS.Palette.gold)
                    .auraGlow(color: DS.Palette.gold)
                    .padding(.top, DS.Spacing.xl)

                Text("Bring your party")
                    .font(.questTitle())
                    .foregroundStyle(DS.Palette.textPrimary)
                Text("Every friend who joins gets 200 starting aura. So do you.")
                    .font(.questBody())
                    .foregroundStyle(DS.Palette.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, DS.Spacing.xl)

                GlassCard {
                    Text(inviteMessage)
                        .font(.questBody())
                        .foregroundStyle(DS.Palette.textPrimary)
                        .multilineTextAlignment(.leading)
                }

                ShareLink(item: inviteMessage) {
                    HStack { Image(systemName: "square.and.arrow.up"); Text("Share invite") }
                        .font(.questHeadline())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, DS.Spacing.l)
                        .background(LinearGradient(colors: [DS.Palette.aura, DS.Palette.auraSoft], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .clipShape(Capsule())
                        .auraGlow()
                }
                Spacer()
            }
            .padding(DS.Spacing.l)
        }
    }
}
