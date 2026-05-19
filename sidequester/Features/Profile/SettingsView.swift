import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @Query private var profiles: [UserProfile]
    @Query private var completions: [QuestCompletion]
    @Query private var posts: [CommunityPost]
    @Query private var answers: [QuizAnswer]

    @AppStorage("notifications.enabled") private var notificationsEnabled: Bool = true
    @AppStorage("haptics.enabled") private var hapticsEnabled: Bool = true

    var body: some View {
        ZStack {
            AppBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: DS.Spacing.l) {
                    HStack {
                        Text("Settings").font(.questTitle()).foregroundStyle(DS.Palette.textPrimary)
                        Spacer()
                        Button("Done") { dismiss() }.foregroundStyle(DS.Palette.aura)
                    }

                    Group {
                        Toggle("Daily quest reminders", isOn: $notificationsEnabled)
                        Toggle("Haptics", isOn: $hapticsEnabled)
                    }
                    .tint(DS.Palette.aura)
                    .padding(DS.Spacing.l)
                    .background(RoundedRectangle(cornerRadius: DS.Radius.card).fill(DS.Palette.mist))
                    .foregroundStyle(DS.Palette.textPrimary)

                    Text("DEVELOPER").font(.questCaption()).tracking(2).foregroundStyle(DS.Palette.auraSoft)

                    VStack(spacing: DS.Spacing.s) {
                        SettingsButton(title: "Show paywall", icon: "lock.fill") {
                            appState.onboardingStep = .paywall
                            dismiss()
                        }
                        SettingsButton(title: "Reset onboarding", icon: "arrow.uturn.backward", role: .destructive) {
                            resetEverything()
                        }
                        SettingsButton(title: "Sign out", icon: "rectangle.portrait.and.arrow.right") {
                            dismiss()
                        }
                    }

                    Spacer()
                }
                .padding(DS.Spacing.l)
            }
        }
    }

    private func resetEverything() {
        for p in profiles { context.delete(p) }
        for c in completions { context.delete(c) }
        for p in posts { context.delete(p) }
        for a in answers { context.delete(a) }
        appState.resetOnboarding()
        dismiss()
    }
}

private struct SettingsButton: View {
    let title: String
    let icon: String
    var role: ButtonRole? = nil
    let action: () -> Void

    var body: some View {
        Button(role: role, action: action) {
            HStack {
                Image(systemName: icon)
                Text(title).font(.questHeadline())
                Spacer()
            }
            .foregroundStyle(role == .destructive ? DS.Palette.danger : DS.Palette.textPrimary)
            .padding(DS.Spacing.l)
            .background(RoundedRectangle(cornerRadius: DS.Radius.card).fill(DS.Palette.mist))
        }
        .buttonStyle(.plain)
    }
}
