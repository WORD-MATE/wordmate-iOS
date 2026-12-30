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
        .buttonStyle(UndimmedButtonStyle())
        .disabled(!isEnabled)
    }
}

/// 비활성 상태에서 시스템이 색을 흐리게 바꾸지 않도록 라벨을 그대로 표시합니다.
private struct UndimmedButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}
