import SwiftUI

struct StudentQuizAnswerChoice: View {
    let index: Int
    let text: String
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 12) {
                Text("\(index + 1)")
                    .font(.system(size: 13, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(QuizQuestionPalette.muted)
                    .frame(width: 14, alignment: .leading)

                Text(text)
                    .font(.system(size: 16, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(QuizQuestionPalette.ink)

                Spacer(minLength: 0)
            }
            .padding(.leading, 18)
            .padding(.trailing, 16)
            .frame(maxWidth: .infinity, minHeight: 56, maxHeight: 56)
            .background(QuizQuestionPalette.card, in: RoundedRectangle(cornerRadius: 6))
            .overlay {
                RoundedRectangle(cornerRadius: 6)
                    .strokeBorder(isSelected ? QuizQuestionPalette.lime : Color.clear, lineWidth: 1.5)
            }
            .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("보기 \(index + 1), \(text)")
        .accessibilityValue(isSelected ? "선택됨" : "선택 안 됨")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
