import SwiftUI

struct BattleRecordRow: View {
    let record: BattleRecord
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                BattlePlacementBadge(placement: record.placement)

                VStack(alignment: .leading, spacing: 0) {
                    Text(record.title)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)
                        .frame(height: 22.5)

                    Text(record.summary)
                        .font(.system(size: 13, weight: .regular))
                        .foregroundStyle(StudentPalette.description)
                        .frame(height: 19.5)
                }
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)

                Text(record.scoreText)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)

                Image("BattleChevronIcon")
                    .resizable()
                    .frame(width: 18, height: 18)
                    .padding(.leading, 4)
            }
            .tracking(-0.15)
            .padding(.vertical, 14)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.isButton)
        .accessibilityLabel("\(record.placement.title), \(record.title), \(record.summary), \(record.scoreText)")
    }
}
