import SwiftUI

struct BattleResultRow: View {
    let player: BattleResultPlayer
    let onReport: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            Text("\(player.rank)")
                .font(.system(size: 15, weight: .heavy))
                .foregroundStyle(StudentPalette.description)
                .frame(width: 20)

            StudentAvatarTile(size: 32, iconSize: 20)

            (
                Text(player.name)
                    .font(.system(size: 15, weight: .bold))
                + Text(" · \(player.correctCount)개 정답")
                    .font(.system(size: 12.5, weight: .bold))
                    .foregroundStyle(StudentPalette.muted)
            )
            .foregroundStyle(StudentPalette.ink)
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)

            Text(player.scoreText)
                .font(.system(size: 15, weight: .heavy))
                .foregroundStyle(StudentPalette.ink)

            if !player.isMe {
                Button(action: onReport) {
                    Text("신고")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(StudentPalette.muted)
                        .padding(.horizontal, 6)
                        .frame(height: 26)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .padding(.leading, 4)
                .accessibilityLabel("\(player.name) 신고")
            }
        }
        .tracking(-0.15)
        .padding(.horizontal, 6)
        .frame(height: 52)
        .background(player.isMe ? StudentPalette.selected : .clear, in: RoundedRectangle(cornerRadius: 4))
        .accessibilityElement(children: .contain)
    }
}
