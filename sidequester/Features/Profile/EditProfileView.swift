import SwiftUI

struct EditProfileView: View {
    @Bindable var user: UserProfile
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            AppBackground()
            VStack(alignment: .leading, spacing: DS.Spacing.l) {
                HStack {
                    Button("Cancel") { dismiss() }.foregroundStyle(DS.Palette.textSecondary)
                    Spacer()
                    Text("Edit profile").font(.questHeadline()).foregroundStyle(DS.Palette.textPrimary)
                    Spacer()
                    Button("Save") { dismiss() }.foregroundStyle(DS.Palette.aura)
                }

                Field(label: "Username") {
                    TextField("", text: $user.username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .foregroundStyle(DS.Palette.textPrimary)
                }
                Field(label: "Bio") {
                    TextField("", text: $user.bio, axis: .vertical)
                        .lineLimit(3...6)
                        .foregroundStyle(DS.Palette.textPrimary)
                }
                Spacer()
            }
            .padding(DS.Spacing.l)
        }
    }
}

private struct Field<Content: View>: View {
    let label: String
    @ViewBuilder var content: () -> Content
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label.uppercased()).font(.questCaption()).tracking(2).foregroundStyle(DS.Palette.auraSoft)
            content()
                .padding(DS.Spacing.m)
                .background(RoundedRectangle(cornerRadius: DS.Radius.card).fill(DS.Palette.mist))
        }
    }
}
