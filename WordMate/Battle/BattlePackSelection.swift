import SwiftUI

struct BattlePackSelection: View {
    let packs: [BattlePack]
    let totalCount: Int
    @Binding var selected: BattlePack
    let onBrowse: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("단어팩")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(StudentPalette.description)
                    .accessibilityAddTraits(.isHeader)

                Spacer()

                Text("단어 10개 이상인 단어팩만 고를 수 있어요")
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(StudentPalette.muted)
            }
            .tracking(-0.15)
            .lineLimit(1)
            .frame(height: 21)

            VStack(spacing: 12) {
                ForEach(packs) { pack in
                    BattlePackOption(pack: pack, isSelected: pack == selected) { selected = pack }
                }
            }

            Button(action: onBrowse) {
                HStack(spacing: 6) {
                    Text("다른 단어팩 고르기")
                        .foregroundStyle(StudentPalette.ink)
                    Text("\(totalCount)개")
                        .foregroundStyle(StudentPalette.muted)
                }
                .font(.system(size: 15, weight: .bold))
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
                .contentShape(RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
            .padding(.top, 12)
        }
    }
}
