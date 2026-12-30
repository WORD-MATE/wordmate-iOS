import SwiftUI

struct BattleParticipantSection: View {
    let room: BattleRoom
    let guide: String
    var onKick: ((BattleParticipant) -> Void)?

    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible())]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                (
                    Text("참가자 \(room.participants.count)")
                    + Text(" / \(room.capacity)명").foregroundStyle(StudentPalette.muted)
                )
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
                .accessibilityAddTraits(.isHeader)

                Spacer(minLength: 8)

                Text(guide)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.muted)
                    .minimumScaleFactor(0.85)
            }
            .tracking(-0.15)
            .lineLimit(1)
            .frame(height: 24)

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    StudentPalette.selected
                    StudentPalette.lime
                        .frame(width: geometry.size.width * CGFloat(room.participants.count) / CGFloat(room.capacity))
                }
            }
            .frame(height: 4)
            .clipShape(RoundedRectangle(cornerRadius: 2))
            .accessibilityHidden(true)

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(room.participants) { participant in
                    BattleParticipantCard(
                        participant: participant,
                        onKick: kickAction(for: participant)
                    )
                }

                ForEach(room.participants.count..<room.capacity, id: \.self) { _ in
                    BattleEmptySeat()
                }
            }
            .padding(.top, 4)
        }
    }

    private func kickAction(for participant: BattleParticipant) -> (() -> Void)? {
        guard let onKick, !participant.isMe else { return nil }
        return { onKick(participant) }
    }
}
