import SwiftUI

struct StudentBattleQuestionView: View {
    @State private var notice: String?

    private let choices = ["consequence", "distinguish", "flexible", "benefit"]

    var body: some View {
        VStack(spacing: 0) {
            BattleProgressHeader(question: 2, totalQuestions: 10, secondsLeft: 8, remainingFraction: 0.755)

            ScrollView {
                VStack(spacing: 0) {
                    BattleStandingBar(rank: 1, score: 0)

                    BattlePromptCard(instruction: "알맞은 영어를 고르세요", prompt: "구별하다")
                        .padding(.top, 28)

                    VStack(spacing: 8) {
                        ForEach(Array(choices.enumerated()), id: \.offset) { index, choice in
                            BattleAnswerChoice(number: index + 1, text: choice) { notice = choice }
                        }
                    }
                    .padding(.top, 16)

                    Text("정답을 고르세요. 고른 뒤에는 바꿀 수 없어요.")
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
}

#Preview("실제 대결 페이지 · 789:20754") {
    StudentBattleQuestionView()
}
