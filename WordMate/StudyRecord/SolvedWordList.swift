import SwiftUI

struct SolvedWordList: View {
    let words: [SolvedWord]
    @State private var showsWrongOnly = false

    private var visibleWords: [SolvedWord] {
        showsWrongOnly ? words.filter { !$0.isCorrect } : words
    }

    var body: some View {
        VStack(spacing: 0) {
            header

            StudentPalette.border.frame(height: 1)
                .padding(.top, 8)

            ForEach(visibleWords) { word in
                SolvedWordRow(word: word)

                if word.id != visibleWords.last?.id {
                    StudentPalette.border.frame(height: 1)
                }
            }
        }
        .padding(.horizontal, 21)
        .padding(.top, 17)
        .padding(.bottom, 9)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var header: some View {
        HStack {
            Text("푼 단어 \(words.count)")
                .font(.system(size: 16, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.ink)
                .accessibilityAddTraits(.isHeader)

            Spacer(minLength: 8)

            Button {
                withAnimation(.easeInOut(duration: 0.18)) { showsWrongOnly.toggle() }
            } label: {
                HStack(spacing: 6) {
                    Text("틀린 단어만")
                        .font(.system(size: 13, weight: .semibold))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.description)
                    StudentSwitch(isOn: showsWrongOnly)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("틀린 단어만 보기")
            .accessibilityValue(showsWrongOnly ? "켬" : "끔")
        }
        .lineLimit(1)
        .frame(height: 26)
    }
}
