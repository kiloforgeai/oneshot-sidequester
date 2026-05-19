import Foundation

enum QuizQuestionKind: Equatable {
    case multipleChoice(options: [String])
    case slider(min: Double, max: Double, step: Double, unit: String)
    case shortText(placeholder: String)
    case longText(placeholder: String)
}

struct QuizQuestion: Identifiable, Equatable {
    let id: Int
    let prompt: String
    let subtitle: String
    let kind: QuizQuestionKind
    let allowBack: Bool
}

enum QuizDeck {
    static let questions: [QuizQuestion] = [
        QuizQuestion(id: 1, prompt: "How often do you doom-scroll?", subtitle: "No judgement. We've all been there.", kind: .multipleChoice(options: ["Never", "Sometimes", "Daily", "Constantly"]), allowBack: false),
        QuizQuestion(id: 2, prompt: "What's missing from your life right now?", subtitle: "Pick the one that hits hardest.", kind: .multipleChoice(options: ["Adventure", "Connection", "Purpose", "Lore"]), allowBack: true),
        QuizQuestion(id: 3, prompt: "Hours per day on your phone?", subtitle: "Be honest — your screen time knows.", kind: .slider(min: 0, max: 12, step: 0.5, unit: "hrs"), allowBack: true),
        QuizQuestion(id: 4, prompt: "Pick your archetype", subtitle: "There are no wrong answers. Only lore.", kind: .multipleChoice(options: ["Wanderer", "Scholar", "Trickster", "Knight"]), allowBack: true),
        QuizQuestion(id: 5, prompt: "How adventurous are you, really?", subtitle: "1 = couch potato. 10 = base jumper.", kind: .slider(min: 1, max: 10, step: 1, unit: "/10"), allowBack: true),
        QuizQuestion(id: 6, prompt: "Biggest blocker to living your life?", subtitle: "What's been getting in the way?", kind: .multipleChoice(options: ["Time", "Energy", "Fear", "Friends"]), allowBack: false),
        QuizQuestion(id: 7, prompt: "One thing you've always wanted to try?", subtitle: "Type it out. Make it real.", kind: .shortText(placeholder: "skydive in iceland..."), allowBack: false),
        QuizQuestion(id: 8, prompt: "How committed are you to changing this?", subtitle: "1 = idle curiosity. 10 = chosen path.", kind: .slider(min: 1, max: 10, step: 1, unit: "/10"), allowBack: false),
        QuizQuestion(id: 9, prompt: "Describe the version of you that's living life to the fullest.", subtitle: "Take your time. This one matters.", kind: .longText(placeholder: "they wake up early and..."), allowBack: false),
        QuizQuestion(id: 10, prompt: "Why are you starting today?", subtitle: "Not tomorrow. Today.", kind: .longText(placeholder: "because i'm tired of..."), allowBack: false)
    ]
}
