import SwiftUI

struct StudentQuizProgressHeader: View {
    let onClose: () -> Void
    var currentQuestion = 1
    var totalQuestions = 10
    var completedQuestions: Int?

    private var progressFraction: CGFloat {
        guard totalQuestions > 0 else { return 0 }
        return min(max(CGFloat(completedQuestions ?? currentQuestion) / CGFloat(totalQuestions), 0), 1)
    }

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onClose) {
                Image("QuizQuestionCloseIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("학습 닫기")

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Capsule().fill(QuizQuestionPalette.progressTrack)
                    Capsule()
                        .fill(QuizQuestionPalette.lime)
                        .frame(width: geometry.size.width * progressFraction)
                }
                .frame(height: 4)
                .frame(maxHeight: .infinity)
            }
            .frame(height: 40)
            .accessibilityElement()
            .accessibilityLabel("학습 진행률")
            .accessibilityValue("총 \(totalQuestions)문항 중 \(currentQuestion)번")

            Text("\(currentQuestion)/\(totalQuestions)")
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(QuizQuestionPalette.muted)
                .frame(minWidth: 44, alignment: .trailing)
                .accessibilityLabel("총 \(totalQuestions)문항 중 \(currentQuestion)번")
        }
        .padding(.horizontal, 12)
        .frame(height: 56)
        .background(Color.white)
    }
}
