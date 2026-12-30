import SwiftUI

struct BattleWrongMark: View {
    var body: some View {
        Image("BattleWrongMarkIcon")
            .resizable()
            .frame(width: 16, height: 16)
            .frame(width: 24, height: 24)
            .background(StudentPalette.destructive, in: Circle())
            .accessibilityHidden(true)
    }
}

struct BattleWrongWordsLink: View {
    let count: Int
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                BattleWrongMark()

                Text("틀린 단어")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Text("\(count)개")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(StudentPalette.muted)

                Image("BattleRecordChevronIcon")
                    .resizable()
                    .frame(width: 16, height: 16)
            }
            .tracking(-0.15)
            .padding(.horizontal, 18)
            .frame(height: 56)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 12))
            .contentShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(Color.white)
    }
}
