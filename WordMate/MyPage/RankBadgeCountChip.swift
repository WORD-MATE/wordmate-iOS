import SwiftUI

struct RankBadgeCountChip: View {
    let medal: RankMedal
    let title: String
    let count: Int

    var body: some View {
        HStack(spacing: 6) {
            RankMedalIcon(medal: medal, size: 18)
                .accessibilityHidden(true)
            Text(title)
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(StudentPalette.description)
            Text("\(count)")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
        }
        .tracking(-0.15)
        .lineLimit(1)
        .fixedSize()
        .padding(.horizontal, 10)
        .frame(height: 32)
        .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 4))
        .accessibilityElement(children: .combine)
    }
}
