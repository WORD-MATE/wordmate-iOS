import SwiftUI

struct BattlePlacementBadge: View {
    let placement: BattleRecord.Placement

    var body: some View {
        Text(placement.title)
            .font(.system(size: 13, weight: .heavy))
            .tracking(-0.15)
            .foregroundStyle(textColor)
            .frame(width: 44, height: 44)
            .background(fillColor, in: RoundedRectangle(cornerRadius: 6))
    }

    private var textColor: Color {
        switch placement {
        case .rank(1): StudentPalette.accentInk
        case .rank: StudentPalette.ink
        case .left: StudentPalette.muted
        }
    }

    private var fillColor: Color {
        switch placement {
        case .rank(1): StudentPalette.lime
        case .rank, .left: StudentPalette.control
        }
    }
}
