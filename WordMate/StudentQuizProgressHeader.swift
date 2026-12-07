import SwiftUI

struct StudentQuizProgressHeader: View {
    let onClose: () -> Void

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
                        .frame(width: geometry.size.width * 0.1)
                }
                .frame(height: 4)
                .frame(maxHeight: .infinity)
            }
            .frame(height: 40)
            .accessibilityElement()
            .accessibilityLabel("학습 진행률")
            .accessibilityValue("10문항 중 1번")

            Text("1/10")
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(QuizQuestionPalette.muted)
                .frame(minWidth: 44, alignment: .trailing)
                .accessibilityLabel("10문항 중 1번")
        }
        .padding(.horizontal, 12)
        .frame(height: 56)
        .background(Color.white)
    }
}
