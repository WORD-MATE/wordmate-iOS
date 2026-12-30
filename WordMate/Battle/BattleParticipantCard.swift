import SwiftUI

struct BattleParticipantCard: View {
    let participant: BattleParticipant
    var onKick: (() -> Void)?

    var body: some View {
        VStack(spacing: 2) {
            StudentAvatarTile(size: 52, iconSize: 32)
                .padding(.bottom, 8)

            (
                Text(participant.name)
                + Text(participant.isMe ? " (나)" : "").foregroundStyle(StudentPalette.muted)
            )
            .font(.system(size: 15, weight: .bold))
            .foregroundStyle(StudentPalette.ink)
            .frame(height: 22.5)

            Text(participant.info)
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 18)
        }
        .tracking(-0.15)
        .lineLimit(1)
        .padding(.horizontal, 12)
        .padding(.top, 20)
        .padding(.bottom, 16)
        .frame(maxWidth: .infinity)
        .background(
            participant.isMe ? StudentPalette.selected : StudentPalette.card,
            in: RoundedRectangle(cornerRadius: 8)
        )
        .overlay(alignment: .topLeading) {
            if participant.isHost {
                Text("방장")
                    .font(.system(size: 12, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.accentInk)
                    .padding(.horizontal, 7)
                    .frame(height: 22)
                    .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 2))
                    .padding(10)
            }
        }
        .overlay(alignment: .topTrailing) {
            if let onKick {
                Button(action: onKick) {
                    Image("BattleKickIcon")
                        .resizable()
                        .frame(width: 16, height: 16)
                        .frame(width: 32, height: 32)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .padding(4)
                .accessibilityLabel("\(participant.name) 내보내기")
            }
        }
        .accessibilityElement(children: .contain)
    }
}

struct BattleEmptySeat: View {
    var body: some View {
        VStack(spacing: 10) {
            Image("BattleSeatIcon")
                .resizable()
                .frame(width: 24, height: 24)
                .frame(width: 52, height: 52)
                .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 6))

            Text("기다리는 중")
                .font(.system(size: 12, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 18)
        }
        .padding(.top, 20)
        .padding(.bottom, 16)
        .frame(maxWidth: .infinity)
        .background(StudentPalette.card.opacity(0.5), in: RoundedRectangle(cornerRadius: 8))
        .accessibilityElement(children: .combine)
    }
}
