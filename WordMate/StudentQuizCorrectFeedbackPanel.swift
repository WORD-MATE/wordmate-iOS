import SwiftUI

struct StudentQuizCorrectFeedbackPanel: View {
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 0) {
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
            .frame(height: 59, alignment: .topLeading)
            .padding(.bottom, 14)

            Button(action: onNext) {
                Text("다음")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Color(red: 11 / 255, green: 12 / 255, blue: 14 / 255))
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(QuizQuestionPalette.lime, in: RoundedRectangle(cornerRadius: 6))
                    .contentShape(RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
            .accessibilityHint("다음 문제 화면은 아직 연결되지 않았습니다.")
        }
        .padding(.top, 24)
    }
}
