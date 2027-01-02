import SwiftUI

struct StudentQuizResultWordRow: View {
    let word: QuizResultWord

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(word.isCorrect ? QuizQuestionPalette.lime : QuizQuestionPalette.wrong)
                    .frame(width: 24, height: 24)
                Image(word.isCorrect ? "LearningCheckIcon" : "LearningWrongIcon")
                    .resizable()
                    .renderingMode(.original)
                    .frame(width: 14, height: 14)
            }
            .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                Text(word.word)
                    .font(.system(size: 17, weight: .bold))
                    .tracking(-0.17)
                    .lineSpacing(0)
                    .foregroundStyle(QuizQuestionPalette.ink)
                    .frame(height: 25.5)
                Text("\(word.meaning), \(word.derivatives)")
                    .font(.system(size: 14, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(QuizResultPalette.muted)
                    .frame(height: 21)
                    .padding(.top, 2)
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(word.isCorrect ? "정답" : "오답"), \(word.word), \(word.meaning), \(word.derivatives)")
    }
}
