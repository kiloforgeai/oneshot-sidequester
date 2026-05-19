import SwiftUI
import SwiftData
import PhotosUI

struct CompletionFlowView: View {
    let quest: Quest
    let onClose: () -> Void

    @Environment(AppState.self) private var appState
    @Environment(\.modelContext) private var context
    @Query private var profiles: [UserProfile]

    @State private var selectedItem: PhotosPickerItem?
    @State private var photoData: Data?
    @State private var stage: Stage = .pickPhoto
    @State private var result: ValidationResult?

    enum Stage { case pickPhoto, judging, verdict }

    var body: some View {
        ZStack {
            AppBackground()
            VStack(spacing: DS.Spacing.l) {
                HStack {
                    Button { onClose() } label: {
                        Image(systemName: "xmark")
                            .padding(10)
                            .background(Circle().fill(DS.Palette.mist))
                            .foregroundStyle(DS.Palette.textPrimary)
                    }
                    Spacer()
                }
                .padding(.horizontal, DS.Spacing.l)

                Spacer(minLength: 0)
                content
                Spacer(minLength: 0)
            }
            .padding(.vertical, DS.Spacing.l)
        }
    }

    @ViewBuilder
    private var content: some View {
        switch stage {
        case .pickPhoto: pickPhotoView
        case .judging: judgingView
        case .verdict: verdictView
        }
    }

    private var pickPhotoView: some View {
        VStack(spacing: DS.Spacing.xl) {
            VStack(spacing: DS.Spacing.s) {
                Text(quest.emoji).font(.system(size: 64))
                Text(quest.title).font(.questTitle())
                    .foregroundStyle(DS.Palette.textPrimary)
                    .multilineTextAlignment(.center)
                Text("Snap a photo as proof.")
                    .font(.questBody())
                    .foregroundStyle(DS.Palette.textSecondary)
            }
            .padding(.horizontal, DS.Spacing.xl)

            if let photoData, let img = UIImage(data: photoData) {
                Image(uiImage: img)
                    .resizable().scaledToFill()
                    .frame(height: 260)
                    .clipShape(RoundedRectangle(cornerRadius: DS.Radius.card))
                    .padding(.horizontal, DS.Spacing.xl)
            }

            VStack(spacing: DS.Spacing.m) {
                PhotosPicker(selection: $selectedItem, matching: .images) {
                    HStack { Image(systemName: "photo.fill"); Text(photoData == nil ? "Choose photo" : "Pick different photo") }
                        .font(.questHeadline())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, DS.Spacing.l)
                        .background(
                            LinearGradient(colors: [DS.Palette.aura, DS.Palette.auraSoft], startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.pill))
                        .auraGlow()
                }

                if photoData != nil {
                    PrimaryButton(title: "Submit for judgment", icon: "sparkles") {
                        Task { await judge() }
                    }
                }
            }
            .padding(.horizontal, DS.Spacing.xl)
        }
        .task(id: selectedItem) {
            guard let item = selectedItem else { return }
            if let data = try? await item.loadTransferable(type: Data.self) {
                photoData = data
            }
        }
    }

    private var judgingView: some View {
        VStack(spacing: DS.Spacing.l) {
            TimelineView(.animation) { ctx in
                let t = ctx.date.timeIntervalSinceReferenceDate
                Image(systemName: "sparkles")
                    .font(.system(size: 80))
                    .foregroundStyle(DS.Palette.gold)
                    .rotationEffect(.degrees(sin(t) * 20))
                    .scaleEffect(1 + 0.1 * sin(t * 2))
                    .auraGlow(color: DS.Palette.gold, radius: 30)
            }
            Text("Claude is judging your aura…")
                .font(.questHeadline())
                .foregroundStyle(DS.Palette.textPrimary)
            Text("Reading the lore from your photo.")
                .font(.questCaption())
                .foregroundStyle(DS.Palette.textSecondary)
        }
    }

    private var verdictView: some View {
        let r = result!
        return VStack(spacing: DS.Spacing.l) {
            Image(systemName: r.success ? "checkmark.seal.fill" : "exclamationmark.triangle.fill")
                .font(.system(size: 80))
                .foregroundStyle(r.success ? DS.Palette.success : DS.Palette.danger)
                .auraGlow(color: r.success ? DS.Palette.success : DS.Palette.danger, radius: 24)

            Text(r.success ? "Quest complete" : "Not quite yet")
                .font(.questTitle())
                .foregroundStyle(DS.Palette.textPrimary)

            if r.success {
                AuraBadge(points: r.auraEarned, size: .large)
            }

            Text(r.verdict)
                .font(.questBody())
                .foregroundStyle(DS.Palette.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, DS.Spacing.xl)

            VStack(spacing: DS.Spacing.m) {
                if r.success {
                    PrimaryButton(title: "Add to my lore", icon: "books.vertical.fill") {
                        onClose()
                    }
                } else {
                    PrimaryButton(title: "Try again", icon: "arrow.clockwise") {
                        stage = .pickPhoto
                    }
                    SecondaryButton(title: "Back to quests", icon: "arrow.left") { onClose() }
                }
            }
            .padding(.horizontal, DS.Spacing.xl)
        }
    }

    private func judge() async {
        guard let photoData else { return }
        stage = .judging
        let r = await appState.validator.validate(photo: photoData, quest: quest)
        result = r

        if r.success, let user = profiles.first {
            user.totalAura += r.auraEarned
            updateStreak(user: user)
        }

        context.insert(QuestCompletion(
            questId: quest.id,
            questTitle: quest.title,
            photoData: photoData,
            verdict: r.verdict,
            auraEarned: r.auraEarned,
            success: r.success
        ))

        withAnimation { stage = .verdict }
    }

    private func updateStreak(user: UserProfile) {
        let cal = Calendar.current
        let today = cal.startOfDay(for: .now)
        if let last = user.lastCompletionDate {
            let lastDay = cal.startOfDay(for: last)
            let days = cal.dateComponents([.day], from: lastDay, to: today).day ?? 0
            if days == 0 {
                // same day; no streak change
            } else if days == 1 {
                user.streakDays += 1
            } else {
                user.streakDays = 1
            }
        } else {
            user.streakDays = 1
        }
        user.lastCompletionDate = .now
    }
}
