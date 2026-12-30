import SwiftUI

struct StudentDailyQuizView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?
    @State private var wrongIndex: Int?
    @State private var isComplete = false

    private let question = DailyQuizQuestion.sample

    private let onHome: () -> Void

    init(initialWrongIndex: Int? = nil, onHome: @escaping () -> Void = { }) {
        self.onHome = onHome
        _wrongIndex = State(initialValue: initialWrongIndex)
    }

    private var isAnswered: Bool { wrongIndex != nil }

    var body: some View {
        if isComplete {
            StudentDailyCompleteView(
                onClose: { dismiss() },
                onHome: onHome,
                onReview: { dismiss() }
            )
        } else {
            quiz
        }
    }

    private var quiz: some View {
        VStack(spacing: 0) {
            StudentQuizProgressHeader(
                onClose: { dismiss() },
                currentQuestion: question.number,
                totalQuestions: question.total,
                completedQuestions: isAnswered ? question.number : question.number - 1
            )

            ScrollView {
                VStack(spacing: 0) {
                    DailyQuizPrompt(kind: question.kind, prompt: question.prompt)

                    VStack(spacing: 8) {
                        ForEach(Array(question.choices.enumerated()), id: \.offset) { index, choice in
                            BattleAnswerChoice(number: index + 1, text: choice, status: status(of: index), textSize: 16) {
                                select(index)
                            }
                        }
                    }
                    .padding(.top, 24)

                    if isAnswered {
                        DailyQuizWrongFeedback(explanation: question.explanation)
                            .padding(.top, 16)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)
            .scrollBounceBehavior(.basedOnSize)

            if isAnswered {
                DailyActionButton(title: "다음") { isComplete = true }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 32)
            }
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }

    private func select(_ index: Int) {
        if index == question.correctIndex {
            // 정답 상태는 Figma에 아직 없습니다.
            notice = "정답 표시"
        } else {
            wrongIndex = index
        }
    }

    private func status(of index: Int) -> BattleAnswerChoice.Status {
        guard let wrongIndex else { return .idle }
        if index == wrongIndex { return .wrong }
        return index == question.correctIndex ? .correct : .dimmed
    }
}

#Preview("퀴즈 문제 · 633:7679") {
    StudentDailyQuizView()
}

#Preview("퀴즈 오답 · 633:7712") {
    StudentDailyQuizView(initialWrongIndex: 0)
}
