import SwiftUI

struct BattlePracticeRow: View {
    let title: String
    let summary: String
    let icon: String
    let iconFrame: CGRect
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(icon)
                    .resizable()
                    .frame(width: iconFrame.width, height: iconFrame.height)
                    .offset(x: iconFrame.minX, y: iconFrame.minY)
                    .frame(width: 24, height: 24, alignment: .topLeading)
                    .frame(width: 44, height: 44)
                    .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))

                VStack(alignment: .leading, spacing: 0) {
                    Text(title)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)
                        .frame(height: 24)

                    Text(summary)
                        .font(.system(size: 13, weight: .regular))
                        .foregroundStyle(StudentPalette.description)
                        .frame(height: 19.5)
                }
                .tracking(-0.15)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)

                Image("BattleChevronIcon")
                    .resizable()
                    .frame(width: 18, height: 18)
            }
            .padding(21)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.isButton)
        .accessibilityLabel("\(title), \(summary)")
    }
}
