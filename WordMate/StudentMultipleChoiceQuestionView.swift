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

    init(
        exitPreview: Bool = false,
        initiallyShowsExitSheet: Bool = false,
        onQuit: (() -> Void)? = nil
    ) {
        self.exitPreview = exitPreview
        self.onQuit = onQuit
        _showsExitSheet = State(initialValue: initiallyShowsExitSheet)
    }

    private var questionWord: String {
        exitPreview ? "flexible" : QuizQuestionContent.word
    }

    private var questionDerivatives: String {
        exitPreview ? "파생어 flexibility" : QuizQuestionContent.derivatives
    }

    private var questionChoices: [String] {
        exitPreview ? ["유연한", "감소하다", "구별하다", "결과"] : QuizQuestionContent.choices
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
                currentQuestion: questionNumber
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
            if index == QuizQuestionContent.correctChoiceIndex {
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

#Preview("4지선다") {
    StudentMultipleChoiceQuestionView()
}
