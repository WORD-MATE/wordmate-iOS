import SwiftUI

struct StudentQuizResultAnswerChoice: View {
    let index: Int
    let text: String
    let isCorrect: Bool

    var body: some View {
        HStack(spacing: 12) {
            Text("\(index + 1)")
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(QuizQuestionPalette.muted)
                .frame(width: 14, alignment: .leading)

            Text(text)
                .font(.system(size: 16, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(QuizQuestionPalette.ink)

            Spacer(minLength: 0)

            if isCorrect {
                Circle()
                    .fill(QuizQuestionPalette.lime)
                    .frame(width: 24, height: 24)
                    .overlay {
                        Image("LearningCheckIcon")
                            .resizable()
                            .frame(width: 14, height: 14)
                    }
                    .accessibilityHidden(true)
            }
        }
        .padding(.leading, 18)
        .padding(.trailing, 16)
        .frame(maxWidth: .infinity, minHeight: 56, maxHeight: 56)
        .background(isCorrect ? QuizQuestionPalette.progressTrack : QuizQuestionPalette.card, in: RoundedRectangle(cornerRadius: 6))
        .opacity(isCorrect ? 1 : 0.4)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("보기 \(index + 1), \(text)")
        .accessibilityValue(isCorrect ? "정답" : "선택할 수 없음")
    }
}
