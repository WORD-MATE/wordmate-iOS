import SwiftUI

struct BattlePackOption: View {
    let pack: BattlePack
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(pack.title)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)

                    Spacer(minLength: 8)

                    StudentSelectionMark(isSelected: isSelected)
                }
                .frame(height: 24)
                .padding(.bottom, 2)

                Text(pack.summary)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)
            }
            .lineLimit(1)
            .padding(17.5)
            .background(
                isSelected ? StudentPalette.selected : StudentPalette.card,
                in: RoundedRectangle(cornerRadius: 8)
            )
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(pack.title), \(pack.summary)")
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }
}
