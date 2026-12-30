import SwiftUI

struct StudentTypedAnswerWrongResult: View {
    let submittedAnswer: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(submittedAnswer)
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(QuizQuestionPalette.wrong)
                .lineLimit(1)
                .padding(.horizontal, 15)
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: 60)
                .background(Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255), in: RoundedRectangle(cornerRadius: 6))
                .overlay {
                    RoundedRectangle(cornerRadius: 6)
                        .strokeBorder(QuizQuestionPalette.wrong, lineWidth: 1)
                }
                .accessibilityLabel("내가 쓴 답 \(submittedAnswer), 오답")

            HStack(spacing: 4) {
                Text("정답")
                    .foregroundStyle(Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255))
                Text(TypedAnswerContent.answer)
                    .fontWeight(.bold)
                    .foregroundStyle(QuizQuestionPalette.ink)
            }
            .font(.system(size: 15, weight: .regular))
            .tracking(-0.15)
            .frame(height: 22.5)
            .accessibilityElement(children: .combine)
        }
    }
}
