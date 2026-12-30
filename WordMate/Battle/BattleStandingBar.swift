import SwiftUI

struct BattleStandingBar: View {
    let rank: Int
    let score: Int

    var body: some View {
        HStack {
            Text("현재 \(rank)위")
            Spacer()
            Text("\(score)점")
        }
        .font(.system(size: 14, weight: .semibold))
        .tracking(-0.15)
        .foregroundStyle(StudentPalette.ink)
        .frame(height: 21)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 6))
        .accessibilityElement(children: .combine)
    }
}
