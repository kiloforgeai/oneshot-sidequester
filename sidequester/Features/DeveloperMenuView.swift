#if DEBUG
import SwiftUI

struct DeveloperMenuView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()
                ScrollView {
                    VStack(alignment: .leading, spacing: DS.Spacing.l) {
                        section(title: "Jump To Screen") {
                            ForEach(OnboardingStep.allCases, id: \.self) { step in
                                row(
                                    label: label(for: step),
                                    detail: detail(for: step),
                                    isActive: appState.onboardingStep == step
                                ) {
                                    appState.onboardingStep = step
                                    dismiss()
                                }
                            }
                        }

                        section(title: "Shortcuts") {
                            row(label: "Reset Onboarding", detail: "Clear saved step and return to intro", isActive: false) {
                                appState.resetOnboarding()
                                dismiss()
                            }
                            row(label: "Return to Onboarding", detail: "Jump back to quiz flow", isActive: false) {
                                appState.onboardingStep = .quiz
                                dismiss()
                            }
                        }

                        section(title: "State") {
                            infoRow(label: "Current Step", value: appState.onboardingStep.rawValue)
                            infoRow(label: "Subscribed", value: appState.isSubscribed ? "Yes" : "No")
                        }
                    }
                    .padding(DS.Spacing.l)
                }
            }
            .navigationTitle("Developer Menu")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundStyle(DS.Palette.auraSoft)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    @ViewBuilder
    private func section<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: DS.Spacing.s) {
            Text(title.uppercased())
                .font(.questCaption())
                .foregroundStyle(DS.Palette.textSecondary)
                .padding(.horizontal, DS.Spacing.xs)
            GlassCard(padding: DS.Spacing.s) {
                VStack(spacing: 0) { content() }
            }
        }
    }

    private func row(label: String, detail: String, isActive: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: DS.Spacing.m) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(label)
                        .font(.questHeadline())
                        .foregroundStyle(DS.Palette.textPrimary)
                    Text(detail)
                        .font(.questCaption())
                        .foregroundStyle(DS.Palette.textSecondary)
                }
                Spacer()
                if isActive {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(DS.Palette.success)
                } else {
                    Image(systemName: "chevron.right")
                        .foregroundStyle(DS.Palette.textSecondary)
                }
            }
            .padding(DS.Spacing.m)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func infoRow(label: String, value: String) -> some View {
        HStack {
            Text(label)
                .font(.questBody())
                .foregroundStyle(DS.Palette.textSecondary)
            Spacer()
            Text(value)
                .font(.questBody())
                .foregroundStyle(DS.Palette.textPrimary)
        }
        .padding(DS.Spacing.m)
    }

    private func label(for step: OnboardingStep) -> String {
        switch step {
        case .intro: return "Intro Video"
        case .quiz: return "Onboarding Quiz"
        case .paywall: return "Paywall"
        case .main: return "Main App"
        }
    }

    private func detail(for step: OnboardingStep) -> String {
        switch step {
        case .intro: return "Launch intro video screen"
        case .quiz: return "Onboarding quiz flow"
        case .paywall: return "Subscription paywall"
        case .main: return "Main tab experience"
        }
    }
}

extension OnboardingStep: CaseIterable {
    public static var allCases: [OnboardingStep] { [.intro, .quiz, .paywall, .main] }
}

struct DeveloperMenuButton: View {
    @Binding var isPresented: Bool

    var body: some View {
        Button {
            isPresented = true
        } label: {
            Image(systemName: "hammer.fill")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(DS.Palette.midnight)
                .frame(width: 38, height: 38)
                .background(
                    Circle()
                        .fill(DS.Palette.gold)
                        .overlay(Circle().strokeBorder(DS.Palette.midnight.opacity(0.3), lineWidth: 1))
                )
                .shadow(color: .black.opacity(0.4), radius: 6, y: 3)
        }
        .accessibilityLabel("Developer Menu")
    }
}
#endif
