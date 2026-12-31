import SwiftUI

struct StudentLearningExitSheet: View {
    let onContinue: () -> Void
    let onQuit: () -> Void
    var savedQuestionCount = 2

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StudentSheetTitle("학습을 멈출까요?")

            VStack(alignment: .leading, spacing: 0) {
                Text("지금까지 푼 \(savedQuestionCount)문항은 저장돼요.")
                    .frame(height: 22.5)
                Text("홈의 이어서 학습에서 다시 시작할 수 있어요.")
                    .frame(height: 22.5)
            }
            .font(.system(size: 15))
            .tracking(-0.15)
            .foregroundStyle(StudentPalette.description)
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            .padding(.top, 6)

            VStack(spacing: 8) {
                Button(action: onContinue) {
                    StudentSheetActionLabel("이어하기", style: .primary)
                }
                .accessibilityHint("학습 화면으로 돌아갑니다.")

                Button(action: onQuit) {
                    StudentSheetActionLabel("그만하기", style: .secondary)
                }
                .accessibilityHint("학습 화면을 나갑니다.")
            }
            .buttonStyle(.plain)
            .padding(.top, 24)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .studentSheetSurface()
    }
}

#Preview("학습 중단 확인") {
    StudentLearningExitSheet(onContinue: {}, onQuit: {})
}
