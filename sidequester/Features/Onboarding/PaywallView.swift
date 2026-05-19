import SwiftUI
import StoreKit

struct PaywallView: View {
    @Environment(AppState.self) private var appState
    @State private var selectedID: String = StoreIDs.annual
    @State private var errorMessage: String?

    private var store: StoreManager { appState.store }
    private var selectedProduct: Product? { store.products.first { $0.id == selectedID } }

    var body: some View {
        ZStack {
            AppBackground()
            ScrollView {
                VStack(spacing: DS.Spacing.l) {
                    header
                    valueProps
                    plans
                    actions
                }
            }
        }
        .task {
            if store.products.isEmpty { await store.load() }
        }
        .onChange(of: store.hasActiveSubscription) { _, active in
            if active {
                withAnimation { appState.onboardingStep = .main }
            }
        }
        .alert("Purchase failed", isPresented: Binding(get: { errorMessage != nil }, set: { if !$0 { errorMessage = nil } })) {
            Button("OK", role: .cancel) { errorMessage = nil }
        } message: {
            Text(errorMessage ?? "")
        }
    }

    private var header: some View {
        VStack(spacing: DS.Spacing.s) {
            Image(systemName: "sparkles")
                .font(.system(size: 56))
                .foregroundStyle(DS.Palette.gold)
                .auraGlow(color: DS.Palette.gold, radius: 24)
                .padding(.top, DS.Spacing.xl)
            Text("Unlock your\nSidequester era")
                .font(.questDisplay())
                .foregroundStyle(DS.Palette.textPrimary)
                .multilineTextAlignment(.center)
            Text("Stop scrolling. Start collecting lore.")
                .font(.questBody())
                .foregroundStyle(DS.Palette.textSecondary)
        }
    }

    private var valueProps: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: DS.Spacing.m) {
                ValueProp(icon: "infinity", title: "Unlimited daily quests", subtitle: "A fresh batch every morning, tuned to you.")
                ValueProp(icon: "brain.head.profile", title: "AI judge", subtitle: "Claude verifies your completions instantly.")
                ValueProp(icon: "flame.fill", title: "Streaks & aura", subtitle: "Build the receipts of a life well lived.")
                ValueProp(icon: "bubble.left.and.bubble.right.fill", title: "Lore community", subtitle: "Trade quest stories with people doing the same.")
                ValueProp(icon: "books.vertical.fill", title: "Your lore log", subtitle: "Every quest, photographed, forever.")
            }
        }
        .padding(.horizontal, DS.Spacing.xl)
    }

    @ViewBuilder
    private var plans: some View {
        VStack(spacing: DS.Spacing.m) {
            if store.isLoading && store.products.isEmpty {
                ProgressView().tint(DS.Palette.aura).padding(DS.Spacing.xl)
            } else if store.products.isEmpty {
                GlassCard {
                    VStack(spacing: DS.Spacing.s) {
                        Text("Couldn't reach the App Store.")
                            .font(.questHeadline()).foregroundStyle(DS.Palette.textPrimary)
                        if let err = store.lastError {
                            Text(err).font(.questCaption()).foregroundStyle(DS.Palette.textSecondary)
                        }
                        SecondaryButton(title: "Try again", icon: "arrow.clockwise") {
                            Task { await store.load() }
                        }
                    }
                }
            } else {
                if let annual = store.annualProduct() {
                    PlanCard(
                        product: annual,
                        selected: selectedID == annual.id,
                        strikePrice: strikePrice(for: annual),
                        equivalent: monthlyEquivalent(for: annual),
                        badge: "BEST VALUE • LIMITED LAUNCH",
                        onTap: { selectedID = annual.id }
                    )
                }
                if let weekly = store.weeklyProduct() {
                    PlanCard(
                        product: weekly,
                        selected: selectedID == weekly.id,
                        strikePrice: nil,
                        equivalent: monthlyEquivalent(for: weekly),
                        badge: nil,
                        onTap: { selectedID = weekly.id }
                    )
                }
            }
        }
        .padding(.horizontal, DS.Spacing.xl)
    }

    private var actions: some View {
        VStack(spacing: DS.Spacing.m) {
            PrimaryButton(
                title: ctaTitle,
                icon: "sparkles",
                isLoading: store.purchaseInFlight != nil
            ) {
                Task { await buy() }
            }
            .disabled(selectedProduct == nil || store.purchaseInFlight != nil)
            .opacity(selectedProduct == nil ? 0.5 : 1)
            .padding(.horizontal, DS.Spacing.xl)

            HStack(spacing: DS.Spacing.l) {
                GhostButton(title: "Restore purchases") {
                    Task {
                        await store.restore()
                        if !store.hasActiveSubscription, let err = store.lastError {
                            errorMessage = err
                        }
                    }
                }
            }
            .padding(.bottom, DS.Spacing.xl)

            Text("Auto-renews. Cancel anytime in Settings.")
                .font(.questCaption())
                .foregroundStyle(DS.Palette.textSecondary)
                .padding(.bottom, DS.Spacing.xl)
        }
    }

    private var ctaTitle: String {
        guard let p = selectedProduct else { return "Start questing" }
        if p.id == StoreIDs.annual { return "Start — \(p.displayPrice) / year" }
        return "Start — \(p.displayPrice) / week"
    }

    private func buy() async {
        guard let product = selectedProduct else { return }
        let outcome = await store.purchase(product)
        switch outcome {
        case .success:
            // entitlement change handler will route forward
            break
        case .userCancelled:
            break
        case .pending:
            errorMessage = "Your purchase is pending approval."
        case .failed(let msg):
            errorMessage = msg
        }
    }

    // Display the annual as "33% off" by computing 1.5x as the fake retail anchor
    private func strikePrice(for product: Product) -> String? {
        let inflated = product.price * 2
        return product.priceFormatStyle.format(inflated)
    }

    private func monthlyEquivalent(for product: Product) -> String? {
        guard let period = product.subscription?.subscriptionPeriod else { return nil }
        let monthly: Decimal
        switch period.unit {
        case .year: monthly = product.price / 12
        case .month: monthly = product.price / Decimal(period.value)
        case .week: monthly = product.price * Decimal(4)
        case .day: monthly = product.price * Decimal(30)
        @unknown default: return nil
        }
        let formatted = product.priceFormatStyle.format(monthly)
        return "\(formatted) / month"
    }
}

private struct ValueProp: View {
    let icon: String
    let title: String
    let subtitle: String
    var body: some View {
        HStack(alignment: .top, spacing: DS.Spacing.m) {
            Image(systemName: icon)
                .font(.headline)
                .foregroundStyle(DS.Palette.aura)
                .frame(width: 28, height: 28)
                .background(Circle().fill(DS.Palette.aura.opacity(0.15)))
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.questHeadline()).foregroundStyle(DS.Palette.textPrimary)
                Text(subtitle).font(.questCaption()).foregroundStyle(DS.Palette.textSecondary)
            }
        }
    }
}

private struct PlanCard: View {
    let product: Product
    let selected: Bool
    let strikePrice: String?
    let equivalent: String?
    let badge: String?
    let onTap: () -> Void

    private var cadenceLabel: String {
        guard let period = product.subscription?.subscriptionPeriod else { return "" }
        switch period.unit {
        case .year: return "/ year"
        case .month: return period.value == 1 ? "/ month" : "/ \(period.value) months"
        case .week: return period.value == 1 ? "/ week" : "/ \(period.value) weeks"
        case .day: return "/ \(period.value) days"
        @unknown default: return ""
        }
    }

    private var titleLabel: String {
        guard let period = product.subscription?.subscriptionPeriod else { return product.displayName }
        switch period.unit {
        case .year: return "Annual"
        case .month: return "Monthly"
        case .week: return "Weekly"
        case .day: return "Daily"
        @unknown default: return product.displayName
        }
    }

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: DS.Spacing.s) {
                if let badge {
                    Text(badge)
                        .font(.questCaption())
                        .foregroundStyle(DS.Palette.midnightDeep)
                        .tracking(1)
                        .padding(.horizontal, DS.Spacing.s)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(DS.Palette.gold))
                }
                HStack(alignment: .firstTextBaseline) {
                    Text(titleLabel).font(.questHeadline()).foregroundStyle(DS.Palette.textPrimary)
                    Spacer()
                    if let strike = strikePrice {
                        Text(strike)
                            .font(.questBody())
                            .foregroundStyle(DS.Palette.textSecondary)
                            .strikethrough()
                    }
                    Text(product.displayPrice).font(.questTitle()).foregroundStyle(DS.Palette.textPrimary)
                    Text(cadenceLabel).font(.questCaption()).foregroundStyle(DS.Palette.textSecondary)
                }
                if let equivalent {
                    Text(equivalent).font(.questCaption()).foregroundStyle(DS.Palette.textSecondary)
                }
            }
            .padding(DS.Spacing.l)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: DS.Radius.card, style: .continuous)
                    .fill(DS.Palette.mist)
                    .overlay(
                        RoundedRectangle(cornerRadius: DS.Radius.card, style: .continuous)
                            .strokeBorder(selected ? DS.Palette.aura : DS.Palette.stroke, lineWidth: selected ? 2 : 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
