import SwiftUI

struct StudentFlashcard: View {
    @Binding var isFlipped: Bool

    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.4)) {
                isFlipped.toggle()
            }
        } label: {
            ZStack {
                face(label: "영어", text: FlashcardContent.word, size: 40, lineHeight: 60, tracking: -1.2, caption: "눌러서 뒤집기")
                    .opacity(isFlipped ? 0 : 1)
                    .animation(.linear(duration: 0.01).delay(0.2), value: isFlipped)

                face(label: "뜻", text: FlashcardContent.meaning, size: 28, lineHeight: 42, tracking: -0.84, caption: FlashcardContent.example)
                    .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
                    .opacity(isFlipped ? 1 : 0)
                    .animation(.linear(duration: 0.01).delay(0.2), value: isFlipped)
            }
            .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0), perspective: 0.3)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isFlipped ? "뜻, \(FlashcardContent.meaning), \(FlashcardContent.example)" : "영어, \(FlashcardContent.word)")
        .accessibilityHint("카드를 뒤집습니다.")
        .accessibilityIdentifier("flashcard")
    }

    private func face(
        label: String,
        text: String,
        size: CGFloat,
        lineHeight: CGFloat,
        tracking: CGFloat,
        caption: String
    ) -> some View {
        VStack(spacing: 12) {
            Text(label)
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(QuizQuestionPalette.muted)
                .frame(height: 18)
            Text(text)
                .font(.system(size: size, weight: .heavy))
                .tracking(tracking)
                .foregroundStyle(QuizQuestionPalette.ink)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .frame(height: lineHeight)
            Text(caption)
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(QuizQuestionPalette.muted)
                .frame(height: 21)
        }
        .padding(28)
        .frame(maxWidth: .infinity)
        .frame(height: 320)
        .background(QuizQuestionPalette.card, in: RoundedRectangle(cornerRadius: 8))
        .contentShape(RoundedRectangle(cornerRadius: 8))
    }
}

enum FlashcardContent {
    static let subtitle = "수능 필수 영단어 Day 12 · 플래시카드"
    static let word = "decline"
    static let meaning = "감소하다, 거절하다"
    static let example = "Sales declined last month."
}
