import Foundation
import UIKit

struct ValidationResult {
    let success: Bool
    let verdict: String
    let auraEarned: Int
}

protocol ClaudeValidationService {
    func validate(photo: Data, quest: Quest) async -> ValidationResult
}

struct MockClaudeValidationService: ClaudeValidationService {
    func validate(photo: Data, quest: Quest) async -> ValidationResult {
        try? await Task.sleep(nanoseconds: 1_400_000_000)
        let success = Double.random(in: 0...1) < 0.82
        if success {
            let lines = [
                "Aura check: ✅ Verified. The lore is real.",
                "Claude saw it. Claude is proud. Aura granted.",
                "Confirmed. This is the energy we wanted.",
                "Genuine sidequest detected. +aura, +respect.",
                "The realm acknowledges your deed."
            ]
            return ValidationResult(success: true, verdict: lines.randomElement()!, auraEarned: quest.auraReward)
        } else {
            let lines = [
                "Hmm — Claude can't verify this one. Try again with a clearer shot?",
                "The photo is mysterious in the wrong way. Re-submit?",
                "Not quite enough proof. The lore demands clarity."
            ]
            return ValidationResult(success: false, verdict: lines.randomElement()!, auraEarned: 0)
        }
    }
}
