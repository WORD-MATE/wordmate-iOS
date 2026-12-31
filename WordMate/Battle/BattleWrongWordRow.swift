import SwiftUI

struct BattleWrongWordRow: View {
    let word: BattleWrongWord

    var body: some View {
        HStack(spacing: 14) {
            BattleWrongMark()

            VStack(alignment: .leading, spacing: 2) {
                Text(word.english)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 25.5)

                Text(word.meaning)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 21)

                Text(word.example)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.muted)
                    .frame(height: 19.5)
            }
            .tracking(-0.15)
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 14)
        .accessibilityElement(children: .combine)
    }
}
