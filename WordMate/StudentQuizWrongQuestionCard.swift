import SwiftUI

struct StudentQuizWrongQuestionCard: View {
    let onSpeakerTap: () -> Void

    var body: some View {
        VStack(spacing: 10) {
            Text(QuizQuestionContent.instruction)
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(QuizQuestionPalette.muted)
                .lineLimit(1)
                .frame(maxWidth: .infinity)
                .frame(height: 19.5)

            HStack(spacing: 4) {
                Text(QuizWrongAnswerContent.word)
                    .font(.system(size: 40, weight: .heavy))
                    .tracking(-1.4)
                    .foregroundStyle(QuizQuestionPalette.ink)
                    .lineLimit(1)
                    .frame(height: 46)

                Button(action: onSpeakerTap) {
                    StudentQuizSpeakerIcon()
                        .frame(width: 20, height: 20)
                        .frame(width: 40, height: 40)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("attempt 발음 듣기")
                .accessibilityHint("발음 기능 안내를 표시합니다.")
            }
            .padding(.leading, 40)

            Color.clear
                .frame(height: 20)
                .accessibilityHidden(true)
        }
        .padding(.horizontal, 20)
        .padding(.top, 32)
        .padding(.bottom, 28)
        .frame(maxWidth: .infinity)
        .background(QuizQuestionPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
