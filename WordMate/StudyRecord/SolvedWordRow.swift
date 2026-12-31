import SwiftUI

struct SolvedWordRow: View {
    let word: SolvedWord

    var body: some View {
        HStack(spacing: 14) {
            Image(word.isCorrect ? "LearningCheckIcon" : "LearningWrongIcon")
                .resizable()
                .frame(width: 14, height: 14)
                .frame(width: 24, height: 24)
                .background(word.isCorrect ? StudentPalette.lime : StudentPalette.destructive, in: Circle())
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 2) {
                Text(word.word)
                    .font(.system(size: 17, weight: .bold))
                    .tracking(-0.17)
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 25.5)
                Text(word.meaning)
                    .font(.system(size: 14, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 21)
            }
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(height: 77)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(word.isCorrect ? "맞음" : "틀림"), \(word.word), \(word.meaning)")
    }
}
