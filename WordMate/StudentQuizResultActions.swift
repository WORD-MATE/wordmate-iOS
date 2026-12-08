import SwiftUI

struct StudentQuizResultActions: View {
    let onWrongOnly: () -> Void
    let onRetryAll: () -> Void
    let onHome: () -> Void

    var body: some View {
        VStack(spacing: 8) {
            Button(action: onWrongOnly) {
                Text("틀린 단어만 풀기")
                    .font(.system(size: 16, weight: .bold))
                    .tracking(-0.2)
                    .foregroundStyle(QuizQuestionPalette.ink)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(QuizQuestionPalette.lime, in: RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)

            Button(action: onRetryAll) {
                Text("다시 풀기")
                    .font(.system(size: 16, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(QuizQuestionPalette.ink)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(QuizResultPalette.secondaryButton, in: RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)

            Button(action: onHome) {
                Text("홈으로")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(QuizResultPalette.muted)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        }
        .padding(.top, 12)
    }
}
