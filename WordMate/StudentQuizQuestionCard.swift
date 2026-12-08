import SwiftUI

struct StudentQuizQuestionCard: View {
    let onSpeakerTap: () -> Void
    var word = QuizQuestionContent.word
    var derivatives = QuizQuestionContent.derivatives
    var instruction = QuizQuestionContent.instruction

    var body: some View {
        VStack(spacing: 10) {
            Text(instruction)
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(QuizQuestionPalette.muted)
                .lineLimit(1)
                .frame(maxWidth: .infinity)

            HStack(spacing: 4) {
                Text(word)
                    .font(.system(size: 40, weight: .heavy))
                    .tracking(-1.4)
                    .foregroundStyle(QuizQuestionPalette.ink)
                    .lineLimit(1)
                    .frame(height: 46)

                Button(action: onSpeakerTap) {
                    SpeakerIcon()
                        .frame(width: 20, height: 20)
                        .frame(width: 40, height: 40)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("\(word) 발음 듣기")
                .accessibilityHint("발음 기능 안내를 표시합니다.")
            }
            .padding(.leading, 40)

            Text(derivatives)
                .font(.system(size: 14, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(QuizQuestionPalette.muted)
                .lineLimit(1)
                .frame(maxWidth: .infinity)
                .frame(height: 21)
        }
        .padding(.horizontal, 20)
        .padding(.top, 32)
        .padding(.bottom, 28)
        .frame(maxWidth: .infinity)
        .background(QuizQuestionPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}

private struct SpeakerIcon: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Image("QuizQuestionSpeakerBody")
                .resizable()
                .frame(width: 12.033, height: 15.83)
                .offset(x: 0.65, y: 2.08)
            Image("QuizQuestionSpeakerWave")
                .resizable()
                .frame(width: 5.383, height: 10.833)
                .offset(x: 14.2, y: 4.6)
        }
        .frame(width: 20, height: 20, alignment: .topLeading)
    }
}
