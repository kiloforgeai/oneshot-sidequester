import Foundation
import StoreKit
import Observation

enum StoreIDs {
    static let annual = "me.ethanjagoda.sidequester.pro.annual"
    static let weekly = "me.ethanjagoda.sidequester.pro.weekly"
    static let all: Set<String> = [annual, weekly]
}

enum PurchaseOutcome {
    case success
    case userCancelled
    case pending
    case failed(String)
}

@Observable
final class StoreManager {
    var products: [Product] = []
    var purchasedProductIDs: Set<String> = []
    var isLoading: Bool = false
    var purchaseInFlight: String?
    var lastError: String?

    private var updatesTask: Task<Void, Never>?

    init() {
        updatesTask = Task { [weak self] in
            for await update in Transaction.updates {
                await self?.handle(update)
            }
        }
    }

    deinit { updatesTask?.cancel() }

    var hasActiveSubscription: Bool { !purchasedProductIDs.isEmpty }

    func annualProduct() -> Product? { products.first { $0.id == StoreIDs.annual } }
    func weeklyProduct() -> Product? { products.first { $0.id == StoreIDs.weekly } }

    func load() async {
        isLoading = true
        defer { isLoading = false }
        do {
            let fetched = try await Product.products(for: StoreIDs.all)
            products = fetched.sorted { lhs, rhs in
                // annual first
                if lhs.id == StoreIDs.annual { return true }
                if rhs.id == StoreIDs.annual { return false }
                return lhs.price < rhs.price
            }
            await refreshEntitlements()
        } catch {
            lastError = "Couldn't load store: \(error.localizedDescription)"
        }
    }

    func refreshEntitlements() async {
        var owned: Set<String> = []
        for await result in Transaction.currentEntitlements {
            if case .verified(let tx) = result {
                if tx.revocationDate == nil {
                    if let exp = tx.expirationDate, exp < .now { continue }
                    owned.insert(tx.productID)
                }
            }
        }
        purchasedProductIDs = owned
    }

    func purchase(_ product: Product) async -> PurchaseOutcome {
        purchaseInFlight = product.id
        defer { purchaseInFlight = nil }
        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                if case .verified(let tx) = verification {
                    await tx.finish()
                    await refreshEntitlements()
                    return .success
                } else {
                    return .failed("Couldn't verify the purchase signature.")
                }
            case .userCancelled:
                return .userCancelled
            case .pending:
                return .pending
            @unknown default:
                return .failed("Unknown purchase result.")
            }
        } catch {
            lastError = error.localizedDescription
            return .failed(error.localizedDescription)
        }
    }

    func restore() async {
        do {
            try await AppStore.sync()
            await refreshEntitlements()
        } catch {
            lastError = "Restore failed: \(error.localizedDescription)"
        }
    }

    private func handle(_ result: VerificationResult<Transaction>) async {
        if case .verified(let tx) = result {
            await tx.finish()
            await refreshEntitlements()
        }
    }
}
