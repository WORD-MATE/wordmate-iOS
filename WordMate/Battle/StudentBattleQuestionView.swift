import SwiftUI

struct StudentBattleQuestionView: View {
    @State private var notice: String?
    @State private var wrongIndex: Int?

    private let choices = ["consequence", "distinguish", "flexible", "benefit"]
    private let correctIndex = 1

    init(initialWrongIndex: Int? = nil) {
        _wrongIndex = State(initialValue: initialWrongIndex)
    }

    private var isAnswered: Bool { wrongIndex != nil }

    var body: some View {
        VStack(spacing: 0) {
            BattleProgressHeader(
                question: 2,
                totalQuestions: 10,
                secondsLeft: isAnswered ? 0 : 8,
                remainingFraction: isAnswered ? 0 : 0.755
            )

            ScrollView {
                VStack(spacing: 0) {
                    BattleStandingBar(rank: isAnswered ? 5 : 1, score: 0, emphasizesRank: isAnswered)

                    BattlePromptCard(instruction: "알맞은 영어를 고르세요", prompt: "구별하다")
                        .padding(.top, 28)

                    VStack(spacing: 8) {
                        ForEach(Array(choices.enumerated()), id: \.offset) { index, choice in
                            BattleAnswerChoice(number: index + 1, text: choice, status: status(of: index)) {
                                select(index)
                            }
                        }
                    }
                    .padding(.top, 16)

                    Text(isAnswered ? "아쉬워요, 오답이에요" : "정답을 고르세요. 고른 뒤에는 바꿀 수 없어요.")
                        .font(.system(size: 15, weight: .bold))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.description)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                        .frame(height: 24)
                        .padding(.top, 16)

                    BattleReactionBar { notice = "리액션 \($0)" }
                        .padding(.top, 16)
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

    private func status(of index: Int) -> BattleAnswerChoice.Status {
        guard let wrongIndex else { return .idle }
        if index == wrongIndex { return .wrong }
        return index == correctIndex ? .correct : .dimmed
    }

    private func select(_ index: Int) {
        if index == correctIndex {
            notice = "정답 표시"
        } else {
            wrongIndex = index
        }
    }
}

#Preview("실제 대결 페이지 · 789:20754") {
    StudentBattleQuestionView()
}

#Preview("틀림 · 789:20515") {
    StudentBattleQuestionView(initialWrongIndex: 0)
}
