import SwiftUI

struct StudentTypedAnswerField: View {
    @Binding var text: String
    let onSubmit: () -> Void

    var body: some View {
        TextField(
            "",
            text: $text,
            prompt: Text(TypedAnswerContent.placeholder)
                .foregroundStyle(QuizQuestionPalette.muted)
        )
        .font(.system(size: 20, weight: .semibold))
        .foregroundStyle(QuizQuestionPalette.ink)
        .submitLabel(.done)
        .autocorrectionDisabled()
        .textInputAutocapitalization(.never)
        .onSubmit(onSubmit)
        .padding(.horizontal, 15)
        .frame(height: 60)
        .background(Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255), in: RoundedRectangle(cornerRadius: 6))
        .accessibilityLabel(TypedAnswerContent.placeholder)
        .accessibilityIdentifier("typed-answer-field")
    }
}
