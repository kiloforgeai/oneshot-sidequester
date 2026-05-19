import SwiftUI
import SwiftData
import PhotosUI

struct ProfileView: View {
    @Query private var profiles: [UserProfile]
    @Query private var completions: [QuestCompletion]
    @State private var editing: Bool = false
    @State private var settings: Bool = false
    @State private var referral: Bool = false
    @State private var avatarItem: PhotosPickerItem?

    private var user: UserProfile? { profiles.first }

    var body: some View {
        ZStack {
            AppBackground()
            ScrollView {
                VStack(spacing: DS.Spacing.l) {
                    headerCard
                    statsCard
                    actionsCard
                }
                .padding(DS.Spacing.l)
            }
        }
        .sheet(isPresented: $editing) {
            if let user { EditProfileView(user: user) }
        }
        .sheet(isPresented: $settings) { SettingsView() }
        .sheet(isPresented: $referral) { ReferralView() }
    }

    private var headerCard: some View {
        GlassCard {
            VStack(spacing: DS.Spacing.m) {
                PhotosPicker(selection: $avatarItem, matching: .images) {
                    avatarView
                }
                .buttonStyle(.plain)
                .task(id: avatarItem) {
                    guard let item = avatarItem else { return }
                    if let data = try? await item.loadTransferable(type: Data.self), let user {
                        user.avatarData = data
                    }
                }

                Text("@\(user?.username ?? "wanderer")")
                    .font(.questTitle())
                    .foregroundStyle(DS.Palette.textPrimary)
                Text(user?.bio ?? "")
                    .font(.questBody())
                    .foregroundStyle(DS.Palette.textSecondary)
                    .multilineTextAlignment(.center)
                if let join = user?.joinDate {
                    Text("joined \(join.formatted(date: .abbreviated, time: .omitted))")
                        .font(.questCaption())
                        .foregroundStyle(DS.Palette.textSecondary)
                }
            }
        }
    }

    @ViewBuilder
    private var avatarView: some View {
        if let data = user?.avatarData, let img = UIImage(data: data) {
            Image(uiImage: img)
                .resizable().scaledToFill()
                .frame(width: 96, height: 96)
                .clipShape(Circle())
                .overlay(Circle().strokeBorder(DS.Palette.aura, lineWidth: 2))
                .auraGlow()
        } else {
            ZStack {
                Circle()
                    .fill(LinearGradient(colors: [DS.Palette.aura, DS.Palette.gold], startPoint: .top, endPoint: .bottom))
                    .frame(width: 96, height: 96)
                Image(systemName: "person.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(.white)
            }
            .auraGlow()
        }
    }

    private var statsCard: some View {
        GlassCard {
            HStack {
                Stat(value: "\(user?.totalAura ?? 0)", label: "AURA")
                Divider().frame(height: 40).background(DS.Palette.stroke)
                Stat(value: "\(user?.streakDays ?? 0)", label: "STREAK")
                Divider().frame(height: 40).background(DS.Palette.stroke)
                Stat(value: "\(completions.filter { $0.success }.count)", label: "QUESTS")
            }
        }
    }

    private var actionsCard: some View {
        VStack(spacing: DS.Spacing.s) {
            ProfileRow(icon: "pencil", title: "Edit profile") { editing = true }
            ProfileRow(icon: "gearshape.fill", title: "Settings") { settings = true }
            ProfileRow(icon: "person.2.fill", title: "Invite friends") { referral = true }
        }
    }
}

private struct Stat: View {
    let value: String
    let label: String
    var body: some View {
        VStack(spacing: 2) {
            Text(value).font(.questTitle()).foregroundStyle(DS.Palette.textPrimary)
            Text(label).font(.questCaption()).tracking(2).foregroundStyle(DS.Palette.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct ProfileRow: View {
    let icon: String
    let title: String
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .foregroundStyle(DS.Palette.aura)
                    .frame(width: 32, height: 32)
                    .background(Circle().fill(DS.Palette.aura.opacity(0.15)))
                Text(title).font(.questHeadline()).foregroundStyle(DS.Palette.textPrimary)
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(DS.Palette.textSecondary)
            }
            .padding(DS.Spacing.l)
            .background(
                RoundedRectangle(cornerRadius: DS.Radius.card)
                    .fill(DS.Palette.mist)
                    .overlay(RoundedRectangle(cornerRadius: DS.Radius.card).strokeBorder(DS.Palette.stroke, lineWidth: 1))
            )
        }
        .buttonStyle(.plain)
    }
}
