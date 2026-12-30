import SwiftUI

struct StudentQuizWrongFeedbackPanel: View {
    let onNext: () -> Void
    var example = QuizWrongAnswerContent.example

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: 10) {
                Circle()
                    .fill(QuizQuestionPalette.wrong)
                    .frame(width: 22, height: 22)
                    .overlay {
                        Image("LearningWrongIcon")
                            .resizable()
                            .frame(width: 14, height: 14)
                    }
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 0) {
                    Text("아쉬워요, 오답노트에 담았어요")
                        .font(.system(size: 15, weight: .bold))
                        .tracking(-0.15)
                        .foregroundStyle(QuizQuestionPalette.wrong)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                        .frame(height: 22, alignment: .topLeading)

                    Text(example)
                        .font(.system(size: 14, weight: .regular))
                        .tracking(-0.15)
                        .foregroundStyle(Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255))
                        .lineLimit(1)
                        .frame(height: 21, alignment: .topLeading)
                        .padding(.top, 2)
                }

                Spacer(minLength: 0)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: 45, alignment: .topLeading)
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
