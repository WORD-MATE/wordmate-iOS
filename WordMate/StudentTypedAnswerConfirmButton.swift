import SwiftUI

struct StudentTypedAnswerConfirmButton: View {
    let isEnabled: Bool
    let onConfirm: () -> Void

    var body: some View {
        Button(action: onConfirm) {
            Text("확인")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(isEnabled ? Color(red: 11 / 255, green: 12 / 255, blue: 14 / 255) : QuizQuestionPalette.muted)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(isEnabled ? QuizQuestionPalette.lime : QuizQuestionPalette.progressTrack, in: RoundedRectangle(cornerRadius: 6))
                .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
    }
}
