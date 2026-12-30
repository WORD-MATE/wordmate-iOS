import SwiftUI

struct RankingPodium: View {
    let entries: [RankingEntry]

    var body: some View {
        GeometryReader { geometry in
            let sideWidth = (geometry.size.width - 24) / 3.15

            HStack(alignment: .bottom, spacing: 12) {
                ForEach([2, 1, 3], id: \.self) { rank in
                    if let entry = entries.first(where: { $0.rank == rank }) {
                        column(entry)
                            .frame(width: rank == 1 ? sideWidth * 1.15 : sideWidth)
                    }
                }
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
        }
        .padding(.horizontal, 24)
        .frame(height: 306)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func column(_ entry: RankingEntry) -> some View {
        let isWinner = entry.rank == 1

        return VStack(spacing: 4) {
            StudentAvatarTile(size: isWinner ? 72 : 56, iconSize: isWinner ? 45 : 35)

            HStack(spacing: 3.5) {
                Text(entry.name)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)

                if let medal = entry.medal {
                    RankMedalIcon(medal: medal)
                }
            }
            .frame(height: 22.5)
            .padding(.top, 6)

            Text(entry.classroom)
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 18)

            Text("\(entry.xp.formatted()) XP")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            Text("\(entry.rank)")
                .font(.system(size: 26, weight: .heavy))
                .foregroundStyle(isWinner ? StudentPalette.accentInk : StudentPalette.muted)
                .frame(maxWidth: .infinity)
                .frame(height: stepHeight(entry.rank))
                .background(
                    isWinner ? StudentPalette.lime : StudentPalette.selected,
                    in: UnevenRoundedRectangle(cornerRadii: RectangleCornerRadii(topLeading: 4, topTrailing: 4))
                )
                .padding(.top, 12)
        }
        .tracking(-0.15)
        .lineLimit(1)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(entry.rank)위 \(entry.name), \(entry.classroom), \(entry.xp) XP")
    }

    private func stepHeight(_ rank: Int) -> CGFloat {
        switch rank {
        case 1: 112
        case 2: 80
        default: 56
        }
    }
}
