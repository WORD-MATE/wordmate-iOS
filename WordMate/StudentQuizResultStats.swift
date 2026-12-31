import SwiftUI

struct StudentQuizResultStats: View {
    var body: some View {
        HStack(spacing: 8) {
            stat(title: "정답", value: "\(QuizResultContent.correctCount)", tint: QuizQuestionPalette.ink)
            stat(title: "오답", value: "\(QuizResultContent.incorrectCount)", tint: QuizQuestionPalette.wrong)
            stat(title: "획득 XP", value: "+\(QuizResultContent.earnedXP)", tint: QuizQuestionPalette.ink)
        }
        .padding(18)
        .background(QuizQuestionPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func stat(title: String, value: String, tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(QuizResultPalette.muted)
                .frame(height: 19.5)
            Text(value)
                .font(.system(size: 26, weight: .heavy))
                .tracking(-0.78)
                .foregroundStyle(tint)
                .frame(height: 39)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 62.5, alignment: .topLeading)
        .accessibilityElement(children: .combine)
    }
}
