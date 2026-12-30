import SwiftUI

struct TeacherMissedWord: Identifiable {
    let word: String
    let meaning: String
    let rate: Int

    var id: String { word }

    static let samples: [TeacherMissedWord] = [
        .init(word: "anticipate", meaning: "예상하다", rate: 61),
        .init(word: "distinguish", meaning: "구별하다", rate: 54),
        .init(word: "apparent", meaning: "명백한", rate: 49),
        .init(word: "consequence", meaning: "결과", rate: 43),
        .init(word: "adequate", meaning: "충분한", rate: 38)
    ]
}

struct TeacherMissedWords: View {
    let words: [TeacherMissedWord]
    var rateSuffix = ""

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(words.enumerated()), id: \.element.id) { index, word in
                row(index + 1, word)

                if word.id != words.last?.id {
                    StudentPalette.border.frame(height: 1)
                }
            }
        }
    }

    private func row(_ rank: Int, _ word: TeacherMissedWord) -> some View {
        HStack(spacing: 12) {
            Text("\(rank)")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(StudentPalette.muted)
                .frame(width: 16)

            VStack(alignment: .leading, spacing: 0) {
                Text(word.word)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 22.5)
                Text(word.meaning)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Text("\(word.rate)%\(rateSuffix)")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(StudentPalette.destructive)
        }
        .tracking(-0.15)
        .lineLimit(1)
        .padding(.vertical, 12)
        .accessibilityElement(children: .combine)
    }
}
