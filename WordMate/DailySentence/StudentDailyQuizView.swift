import SwiftUI

struct StudentDailyQuizView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?

    private let question = DailyQuizQuestion.sample

    var body: some View {
        VStack(spacing: 0) {
            StudentQuizProgressHeader(
                onClose: { dismiss() },
                currentQuestion: question.number,
                totalQuestions: question.total,
                completedQuestions: question.number - 1
            )

            ScrollView {
                VStack(spacing: 0) {
                    DailyQuizPrompt(kind: question.kind, prompt: question.prompt)

                    VStack(spacing: 8) {
                        ForEach(Array(question.choices.enumerated()), id: \.offset) { index, choice in
                            BattleAnswerChoice(number: index + 1, text: choice, textSize: 16) {
                                select(index)
                            }
                        }
                    }
                    .padding(.top, 24)
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)
            .scrollBounceBehavior(.basedOnSize)
        }
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }

    private func select(_ index: Int) {
        notice = index == question.correctIndex ? "정답 표시" : "오답 표시"
    }
}

#Preview("퀴즈 문제 · 633:7679") {
    StudentDailyQuizView()
}
