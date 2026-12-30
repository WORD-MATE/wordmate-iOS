import SwiftUI

struct BattleProgressHeader: View {
    let question: Int
    let totalQuestions: Int
    let secondsLeft: Int
    let remainingFraction: CGFloat

    var body: some View {
        HStack(spacing: 12) {
            Text("Q\(question)/\(totalQuestions)")
                .font(.system(size: 12, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.accentInk)
                .padding(.horizontal, 7)
                .frame(height: 22)
                .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 2))
                .accessibilityLabel("총 \(totalQuestions)문항 중 \(question)번")

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    StudentPalette.selected
                    StudentPalette.destructive
                        .frame(width: geometry.size.width * remainingFraction)
                }
            }
            .frame(height: 8)
            .clipShape(RoundedRectangle(cornerRadius: 2))
            .accessibilityHidden(true)

            Text("\(secondsLeft)")
                .font(.system(size: 20, weight: .heavy))
                .tracking(-0.15)
                .monospacedDigit()
                .foregroundStyle(secondsLeft == 0 ? StudentPalette.destructive : StudentPalette.ink)
                .frame(minWidth: 28, alignment: .trailing)
                .accessibilityLabel("\(secondsLeft)초 남음")
        }
        .padding(.horizontal, 12)
        .frame(height: 56)
    }
}
