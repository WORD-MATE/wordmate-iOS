import SwiftUI

struct DailyWordSection: View {
    let words: [DailyWord]
    @Binding var index: Int
    let onNotice: (String) -> Void
    let onStartQuiz: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("핵심 어휘")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 27)
                .accessibilityAddTraits(.isHeader)

            Text("\(index + 1) / \(words.count)")
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(StudentPalette.description)
                .frame(height: 20)
                .padding(.top, 2)

            DailyWordCard(
                number: index + 1,
                word: words[index],
                onListen: { onNotice("발음 듣기") },
                onFavorite: { onNotice("즐겨찾기") }
            )
            .padding(.top, 14)

            controls
                .padding(.top, 12)
        }
    }

    private var controls: some View {
        HStack {
            DailyWordPageButton(title: "이전", leadingIcon: "DailyPreviousIcon") { index -= 1 }
                .disabled(index == 0)
                .opacity(index == 0 ? 0.35 : 1)

            Spacer(minLength: 8)

            HStack(spacing: 6) {
                ForEach(words.indices, id: \.self) { page in
                    Capsule()
                        .fill(page == index ? StudentPalette.lime : StudentPalette.selected)
                        .frame(width: page == index ? 18 : 6, height: 6)
                }
            }
            .accessibilityHidden(true)

            Spacer(minLength: 8)

            if index == words.count - 1 {
                DailyWordPageButton(
                    title: "퀴즈 풀기",
                    trailingIcon: "DailyQuizNextIcon",
                    isAccent: true,
                    action: onStartQuiz
                )
            } else {
                DailyWordPageButton(title: "다음", trailingIcon: "DailyNextIcon") { index += 1 }
            }
        }
        .animation(.easeInOut(duration: 0.18), value: index)
    }
}
