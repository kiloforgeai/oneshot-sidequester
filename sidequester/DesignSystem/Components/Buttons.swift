import SwiftUI

struct PrimaryButton: View {
    let title: String
    var icon: String? = nil
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: DS.Spacing.s) {
                if isLoading {
                    ProgressView().tint(.white)
                } else if let icon {
                    Image(systemName: icon)
                }
                Text(title)
                    .font(.questHeadline())
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, DS.Spacing.l)
            .background(
                LinearGradient(
                    colors: [DS.Palette.aura, DS.Palette.auraSoft],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: DS.Radius.pill, style: .continuous))
            .auraGlow()
        }
        .buttonStyle(.plain)
        .disabled(isLoading)
    }
}

struct SecondaryButton: View {
    let title: String
    var icon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: DS.Spacing.s) {
                if let icon { Image(systemName: icon) }
                Text(title).font(.questHeadline())
            }
            .foregroundStyle(DS.Palette.textPrimary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, DS.Spacing.l)
            .background(
                RoundedRectangle(cornerRadius: DS.Radius.pill, style: .continuous)
                    .fill(DS.Palette.mist)
                    .overlay(
                        RoundedRectangle(cornerRadius: DS.Radius.pill, style: .continuous)
                            .strokeBorder(DS.Palette.stroke, lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

struct GhostButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.questCaption())
                .foregroundStyle(DS.Palette.textSecondary)
                .underline()
        }
        .buttonStyle(.plain)
    }
}
