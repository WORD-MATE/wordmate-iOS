import SwiftUI

struct StudentLearningExitSheet: View {
    let onContinue: () -> Void
    let onQuit: () -> Void
    var savedQuestionCount = 2

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("학습을 멈출까요?")
                .font(.system(size: 19, weight: .heavy))
                .tracking(-0.15)
                .foregroundStyle(QuizQuestionPalette.ink)
                .frame(maxWidth: .infinity, alignment: .leading)

            Text("지금까지 푼 \(savedQuestionCount)문항은 저장돼요.\n홈의 이어서 학습에서 다시 시작할 수 있어요.")
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .lineSpacing(0)
                .foregroundStyle(Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255))
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 6)

            VStack(spacing: 8) {
                Button(action: onContinue) {
                    Text("이어하기")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(Color(red: 11 / 255, green: 12 / 255, blue: 14 / 255))
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(QuizQuestionPalette.lime, in: RoundedRectangle(cornerRadius: 6))
                        .contentShape(RoundedRectangle(cornerRadius: 6))
                }
                .buttonStyle(.plain)
                .accessibilityHint("학습 화면으로 돌아갑니다.")

                Button(action: onQuit) {
                    Text("그만하기")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(QuizQuestionPalette.ink)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(QuizQuestionPalette.card, in: RoundedRectangle(cornerRadius: 6))
                        .contentShape(RoundedRectangle(cornerRadius: 6))
                }
                .buttonStyle(.plain)
                .accessibilityHint("학습 화면을 나갑니다.")
            }
            .padding(.top, 24)
            .frame(height: 128, alignment: .bottom)
        }
        .padding(.horizontal, 20)
        .padding(.top, 24)
        .padding(.bottom, 20)
        .frame(maxWidth: 480)
        .background {
            UnevenRoundedRectangle(
                cornerRadii: RectangleCornerRadii(topLeading: 8, topTrailing: 8)
            )
            .fill(Color.white)
        }
        .accessibilityAddTraits(.isModal)
    }
}

#Preview("학습 중단 확인") {
    StudentLearningExitSheet(onContinue: {}, onQuit: {})
}
