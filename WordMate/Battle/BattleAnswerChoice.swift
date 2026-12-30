import SwiftUI

struct BattleAnswerChoice: View {
    let number: Int
    let text: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Text("\(number)")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(StudentPalette.muted)
                    .frame(width: 14, alignment: .leading)

                Text(text)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .lineLimit(1)

                Spacer(minLength: 0)
            }
            .padding(.leading, 19.5)
            .padding(.trailing, 17.5)
            .frame(height: 56)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("보기 \(number), \(text)")
    }
}
