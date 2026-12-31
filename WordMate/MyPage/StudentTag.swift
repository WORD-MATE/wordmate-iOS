import SwiftUI

struct StudentTag: View {
    let title: String
    var isAccent = false
    var medal: RankMedal?

    var body: some View {
        HStack(spacing: 4) {
            if let medal {
                RankMedalIcon(medal: medal, size: 14)
                    .accessibilityHidden(true)
            }

            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(isAccent ? StudentPalette.accentInk : StudentPalette.description)
        }
        .lineLimit(1)
        .fixedSize()
        .padding(.horizontal, 7)
        .frame(height: 22)
        .background(
            isAccent ? StudentPalette.lime : StudentPalette.selected,
            in: RoundedRectangle(cornerRadius: 2)
        )
    }
}
