import SwiftUI

struct StudentQuizCorrectFeedbackPanel: View {
    let onNext: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Circle()
                .fill(QuizQuestionPalette.lime)
                .frame(width: 22, height: 22)
                .overlay {
                    Image("LearningCheckIcon")
                        .resizable()
                        .frame(width: 14, height: 14)
                }
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                Text("정답이에요")
                    .font(.system(size: 15, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(QuizQuestionPalette.ink)
                    .frame(height: 22, alignment: .topLeading)

                Text(QuizQuestionContent.correctExample)
                    .font(.system(size: 14, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(QuizQuestionPalette.muted)
                    .lineLimit(1)
                    .frame(height: 23, alignment: .topLeading)
                    .padding(.top, 2)
            }

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 47, alignment: .topLeading)
    }
}
