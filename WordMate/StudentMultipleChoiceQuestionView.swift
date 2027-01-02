import SwiftUI

struct StudentMultipleChoiceQuestionView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedOption: Int?
    @State private var showsCorrectFeedback = false
    @State private var showsWrongFeedback = false
    @State private var showsExitSheet: Bool
    @State private var showsNotice = false

    private let exitPreview: Bool
    private let onQuit: (() -> Void)?
    private let resultRetry: ResultRetry?

    init(
        exitPreview: Bool = false,
        initiallyShowsExitSheet: Bool = false,
        resultRetry: ResultRetry? = nil,
        onQuit: (() -> Void)? = nil
    ) {
        self.exitPreview = exitPreview
        self.resultRetry = resultRetry
        self.onQuit = onQuit
        _showsExitSheet = State(initialValue: initiallyShowsExitSheet)
    }

    private var questionWord: String {
        if exitPreview { return "flexible" }
        if resultRetry == .wrongOnly { return QuizWrongAnswerContent.word }
        return QuizQuestionContent.word
    }

    private var questionDerivatives: String {
        if exitPreview { return "파생어 flexibility" }
        if resultRetry == .wrongOnly { return "파생어 attempted · attempting" }
        return QuizQuestionContent.derivatives
    }

    private var questionChoices: [String] {
        if exitPreview { return ["유연한", "감소하다", "구별하다", "결과"] }
        if resultRetry == .wrongOnly { return QuizWrongAnswerContent.choices }
        return QuizQuestionContent.choices
    }

    private var questionNumber: Int {
        exitPreview ? 3 : 1
    }

    private var savedQuestionCount: Int {
        max(questionNumber - 1, 0)
    }

    @ViewBuilder
    var body: some View {
        Group {
            if showsCorrectFeedback {
                StudentQuizCorrectFeedbackView {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showsCorrectFeedback = false
                    }
                }
                .transition(.opacity)
            } else if showsWrongFeedback {
                StudentQuizWrongFeedbackView {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showsWrongFeedback = false
                        selectedOption = nil
                    }
                }
                .transition(.opacity)
            } else {
                questionContent
                    .transition(.opacity)
            }
        }
        .foregroundStyle(QuizQuestionPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .overlay {
            if showsExitSheet {
                ZStack(alignment: .bottom) {
                    Color.black.opacity(0.45)
                        .ignoresSafeArea()
                        .accessibilityHidden(true)

                    StudentLearningExitSheet(
                        onContinue: continueLearning,
                        onQuit: quitLearning,
                        savedQuestionCount: savedQuestionCount
                    )
                    .frame(maxWidth: .infinity, alignment: .bottom)
                }
                .ignoresSafeArea(edges: .bottom)
                .transition(.opacity)
                .zIndex(1)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: showsExitSheet)
        .alert("발음 듣기", isPresented: $showsNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("발음 재생 기능은 아직 연결되지 않았어요.")
        }
    }

    private var questionContent: some View {
        VStack(spacing: 0) {
            StudentQuizProgressHeader(
                onClose: showExitConfirmation,
                currentQuestion: questionNumber,
                completedQuestions: savedQuestionCount
            )

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Text(QuizQuestionContent.subtitle)
                        .font(.system(size: 13, weight: .regular))
                        .tracking(-0.15)
                        .foregroundStyle(QuizQuestionPalette.muted)
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                        .frame(height: 44, alignment: .topLeading)

                    StudentQuizQuestionCard(
                        onSpeakerTap: { showsNotice = true },
                        word: questionWord,
                        derivatives: questionDerivatives
                    )
                    .padding(.bottom, 16)

                    VStack(spacing: 8) {
                        ForEach(Array(questionChoices.enumerated()), id: \.offset) { index, choice in
                            StudentQuizAnswerChoice(
                                index: index,
                                text: choice,
                                isSelected: selectedOption == index,
                                onSelect: { selectAnswer(at: index) }
                            )
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 32)
                .frame(maxWidth: 560, alignment: .leading)
                .frame(maxWidth: .infinity, alignment: .top)
            }
            .scrollIndicators(.hidden)
        }
        .accessibilityHidden(showsExitSheet)
    }

    private func selectAnswer(at index: Int) {
        withAnimation(.easeInOut(duration: 0.2)) {
            let correctChoiceIndex = resultRetry == .wrongOnly
                ? QuizWrongAnswerContent.correctChoiceIndex
                : QuizQuestionContent.correctChoiceIndex
            if index == correctChoiceIndex {
                showsCorrectFeedback = true
            } else {
                selectedOption = index
                showsWrongFeedback = true
            }
        }
    }

    private func showExitConfirmation() {
        withAnimation(.easeInOut(duration: 0.2)) {
            showsExitSheet = true
        }
    }

    private func continueLearning() {
        withAnimation(.easeInOut(duration: 0.2)) {
            showsExitSheet = false
        }
    }

    private func quitLearning() {
        if let onQuit {
            onQuit()
        } else {
            dismiss()
        }
    }
}

enum ResultRetry {
    case wrongOnly
    case all
}

#Preview("4지선다") {
    StudentMultipleChoiceQuestionView()
}
