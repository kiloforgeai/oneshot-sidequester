import SwiftUI
import Observation

enum OnboardingStep: String, Codable {
    case intro, quiz, paywall, main
}

@Observable
final class AppState {
    var onboardingStep: OnboardingStep {
        didSet { UserDefaults.standard.set(onboardingStep.rawValue, forKey: "onboardingStep") }
    }

    let validator: ClaudeValidationService
    let store: StoreManager

    var isSubscribed: Bool { store.hasActiveSubscription }

    init() {
        let raw = UserDefaults.standard.string(forKey: "onboardingStep") ?? OnboardingStep.intro.rawValue
        self.onboardingStep = OnboardingStep(rawValue: raw) ?? .intro
        self.validator = MockClaudeValidationService()
        self.store = StoreManager()
    }

    func resetOnboarding() {
        UserDefaults.standard.removeObject(forKey: "onboardingStep")
        onboardingStep = .intro
    }
}
