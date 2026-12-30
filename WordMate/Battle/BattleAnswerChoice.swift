import SwiftUI

struct BattleAnswerChoice: View {
    enum Status {
        case idle
        case wrong
        case correct
        case dimmed
    }

    let number: Int
    let text: String
    var status = Status.idle
    var textSize: CGFloat = 17
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Text("\(number)")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(status == .wrong ? StudentPalette.destructive : StudentPalette.muted)
                    .frame(width: 14, alignment: .leading)

                Text(text)
                    .font(.system(size: textSize, weight: .bold))
                    .foregroundStyle(status == .wrong ? StudentPalette.destructive : StudentPalette.ink)
                    .lineLimit(1)

                Spacer(minLength: 0)
            }
            .padding(.leading, 19.5)
            .padding(.trailing, 17.5)
            .frame(height: 56)
            .background(fillColor, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .opacity(status == .dimmed ? 0.4 : 1)
        .allowsHitTesting(status == .idle)
        .accessibilityLabel("보기 \(number), \(text)")
        .accessibilityValue(accessibilityStatus)
    }

    private var fillColor: Color {
        switch status {
        case .wrong, .correct: StudentPalette.selected
        case .idle, .dimmed: StudentPalette.card
        }
    }

    private var accessibilityStatus: String {
        switch status {
        case .wrong: "내가 고른 오답"
        case .correct: "정답"
        case .idle, .dimmed: ""
        }
    }
}
