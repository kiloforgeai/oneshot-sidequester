import SwiftUI
import SwiftData

struct OnboardingFlowView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.modelContext) private var context

    @State private var index: Int = 0
    @State private var mcAnswer: String = ""
    @State private var sliderAnswer: Double = 5
    @State private var textAnswer: String = ""

    private var question: QuizQuestion { QuizDeck.questions[index] }
    private var progress: Double { Double(index + 1) / Double(QuizDeck.questions.count) }

    var body: some View {
        ZStack {
            AppBackground()
            VStack(spacing: DS.Spacing.l) {
                header

                ScrollView {
                    VStack(alignment: .leading, spacing: DS.Spacing.l) {
                        VStack(alignment: .leading, spacing: DS.Spacing.s) {
                            Text("Q\(index + 1) of \(QuizDeck.questions.count)")
                                .font(.questCaption())
                                .foregroundStyle(DS.Palette.auraSoft)
                                .tracking(2)
                            Text(question.prompt)
                                .font(.questTitle())
                                .foregroundStyle(DS.Palette.textPrimary)
                            Text(question.subtitle)
                                .font(.questBody())
                                .foregroundStyle(DS.Palette.textSecondary)
                        }
                        .padding(.horizontal, DS.Spacing.xl)
                        .padding(.top, DS.Spacing.s)

                        answerView
                            .padding(.horizontal, DS.Spacing.xl)
                    }
                }

                footer
            }
        }
        .id(question.id)
        .transition(.opacity)
        .animation(.easeInOut(duration: 0.25), value: index)
    }

    private var header: some View {
        VStack(spacing: DS.Spacing.s) {
            HStack {
                if question.allowBack && index > 0 {
                    Button {
                        withAnimation { index -= 1; resetForCurrent() }
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.headline)
                            .foregroundStyle(DS.Palette.textSecondary)
                            .padding(10)
                            .background(Circle().fill(DS.Palette.mist))
                    }
                }
                Spacer()
            }
            .padding(.horizontal, DS.Spacing.xl)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(DS.Palette.stroke)
                    Capsule()
                        .fill(LinearGradient(colors: [DS.Palette.aura, DS.Palette.gold], startPoint: .leading, endPoint: .trailing))
                        .frame(width: geo.size.width * progress)
                        .animation(.spring(), value: progress)
                }
            }
            .frame(height: 6)
            .padding(.horizontal, DS.Spacing.xl)
        }
        .padding(.top, DS.Spacing.s)
    }

    @ViewBuilder
    private var answerView: some View {
        switch question.kind {
        case .multipleChoice(let options):
            VStack(spacing: DS.Spacing.m) {
                ForEach(options, id: \.self) { opt in
                    Button {
                        mcAnswer = opt
                    } label: {
                        HStack {
                            Text(opt).font(.questHeadline())
                            Spacer()
                            if mcAnswer == opt {
                                Image(systemName: "checkmark.circle.fill").foregroundStyle(DS.Palette.aura)
                            }
                        }
                        .foregroundStyle(DS.Palette.textPrimary)
                        .padding(DS.Spacing.l)
                        .background(
                            RoundedRectangle(cornerRadius: DS.Radius.card, style: .continuous)
                                .fill(DS.Palette.mist)
                                .overlay(
                                    RoundedRectangle(cornerRadius: DS.Radius.card, style: .continuous)
                                        .strokeBorder(mcAnswer == opt ? DS.Palette.aura : DS.Palette.stroke, lineWidth: mcAnswer == opt ? 2 : 1)
                                )
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        case .slider(let lo, let hi, let step, let unit):
            VStack(spacing: DS.Spacing.l) {
                Text("\(formatted(sliderAnswer)) \(unit)")
                    .font(.questNumber())
                    .foregroundStyle(DS.Palette.gold)
                    .auraGlow(color: DS.Palette.gold)
                Slider(value: $sliderAnswer, in: lo...hi, step: step)
                    .tint(DS.Palette.aura)
                HStack {
                    Text("\(formatted(lo)) \(unit)").font(.questCaption()).foregroundStyle(DS.Palette.textSecondary)
                    Spacer()
                    Text("\(formatted(hi)) \(unit)").font(.questCaption()).foregroundStyle(DS.Palette.textSecondary)
                }
            }
            .padding(DS.Spacing.l)
            .background(RoundedRectangle(cornerRadius: DS.Radius.card).fill(DS.Palette.mist))
        case .shortText(let placeholder):
            TextField("", text: $textAnswer, prompt: Text(placeholder).foregroundStyle(DS.Palette.textSecondary))
                .textFieldStyle(.plain)
                .font(.questHeadline())
                .foregroundStyle(DS.Palette.textPrimary)
                .padding(DS.Spacing.l)
                .background(RoundedRectangle(cornerRadius: DS.Radius.card).fill(DS.Palette.mist))
        case .longText(let placeholder):
            ZStack(alignment: .topLeading) {
                if textAnswer.isEmpty {
                    Text(placeholder)
                        .foregroundStyle(DS.Palette.textSecondary)
                        .padding(DS.Spacing.l + 4)
                }
                TextEditor(text: $textAnswer)
                    .scrollContentBackground(.hidden)
                    .font(.questBody())
                    .foregroundStyle(DS.Palette.textPrimary)
                    .padding(DS.Spacing.s)
                    .frame(minHeight: 160)
            }
            .background(RoundedRectangle(cornerRadius: DS.Radius.card).fill(DS.Palette.mist))
        }
    }

    private var footer: some View {
        PrimaryButton(title: index == QuizDeck.questions.count - 1 ? "Seal my answers" : "Continue", icon: "arrow.right") {
            saveAndAdvance()
        }
        .disabled(!isAnswered)
        .opacity(isAnswered ? 1 : 0.5)
        .padding(.horizontal, DS.Spacing.xl)
        .padding(.bottom, DS.Spacing.l)
    }

    private var isAnswered: Bool {
        switch question.kind {
        case .multipleChoice: return !mcAnswer.isEmpty
        case .slider: return true
        case .shortText, .longText: return textAnswer.trimmingCharacters(in: .whitespacesAndNewlines).count >= 3
        }
    }

    private func formatted(_ d: Double) -> String {
        d.truncatingRemainder(dividingBy: 1) == 0 ? "\(Int(d))" : String(format: "%.1f", d)
    }

    private func resetForCurrent() {
        mcAnswer = ""
        sliderAnswer = {
            if case .slider(let lo, let hi, _, _) = question.kind { return (lo + hi) / 2 }
            return 5
        }()
        textAnswer = ""
    }

    private func saveAndAdvance() {
        let value: String
        switch question.kind {
        case .multipleChoice: value = mcAnswer
        case .slider(_, _, _, let unit): value = "\(formatted(sliderAnswer)) \(unit)"
        case .shortText, .longText: value = textAnswer
        }
        context.insert(QuizAnswer(prompt: question.prompt, answer: value, order: index))

        if index == QuizDeck.questions.count - 1 {
            withAnimation { appState.onboardingStep = .paywall }
        } else {
            withAnimation { index += 1; resetForCurrent() }
        }
    }
}
