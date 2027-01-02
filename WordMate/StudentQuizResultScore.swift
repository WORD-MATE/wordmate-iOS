import SwiftUI

struct StudentQuizResultScore: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Text("50")
                .font(.system(size: 96, weight: .heavy))
                .tracking(-0.75)
                .foregroundStyle(QuizQuestionPalette.ink)
                .frame(height: 96)
            Text("%")
                .font(.system(size: 32, weight: .heavy))
                .foregroundStyle(QuizResultPalette.muted)
                .frame(height: 32)
                .offset(x: 126.75, y: 54.5)
        }
        .frame(maxWidth: .infinity, minHeight: 96, maxHeight: 96, alignment: .topLeading)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("50퍼센트")
    }
}
