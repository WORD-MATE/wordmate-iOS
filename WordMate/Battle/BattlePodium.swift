import SwiftUI

struct BattlePodium: View {
    let players: [BattleResultPlayer]

    var body: some View {
        GeometryReader { geometry in
            let sideWidth = (geometry.size.width - 16) / 3.15

            HStack(alignment: .bottom, spacing: 8) {
                ForEach([2, 1, 3], id: \.self) { rank in
                    if let player = players.first(where: { $0.rank == rank }) {
                        column(player)
                            .frame(width: rank == 1 ? sideWidth * 1.15 : sideWidth)
                    }
                }
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
        }
        .frame(height: 228)
    }

    private func column(_ player: BattleResultPlayer) -> some View {
        let isWinner = player.rank == 1

        return VStack(spacing: 4) {
            StudentAvatarTile(size: isWinner ? 64 : 52, iconSize: isWinner ? 40 : 32)

            Text(player.name)
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 22.5)
                .padding(.top, 6)

            Text(player.scoreText)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            Text("\(player.rank)")
                .font(.system(size: 22, weight: .heavy))
                .foregroundStyle(isWinner ? StudentPalette.accentInk : StudentPalette.muted)
                .frame(maxWidth: .infinity)
                .frame(height: stepHeight(player.rank))
                .background(
                    isWinner ? StudentPalette.lime : StudentPalette.control,
                    in: UnevenRoundedRectangle(cornerRadii: RectangleCornerRadii(topLeading: 4, topTrailing: 4))
                )
                .padding(.top, 8)
        }
        .tracking(-0.15)
        .lineLimit(1)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(player.rank)위 \(player.name), \(player.scoreText)점")
    }

    private func stepHeight(_ rank: Int) -> CGFloat {
        switch rank {
        case 1: 96
        case 2: 68
        default: 48
        }
    }
}
