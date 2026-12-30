import SwiftUI

struct BattleWaitingBanner: View {
    var body: some View {
        HStack(spacing: 10) {
            Circle()
                .fill(StudentPalette.lime)
                .frame(width: 8, height: 8)
                .background {
                    Circle()
                        .fill(StudentPalette.lime.opacity(0.05))
                        .frame(width: 23.24, height: 23.24)
                }

            Text("방장을 기다리는 중")
                .font(.system(size: 15, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 56)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 6))
        .accessibilityElement(children: .combine)
    }
}
