import SwiftUI

struct BattleCapacityCard: View {
    @Binding var capacity: Int

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 0) {
                    Text("최대 인원")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)
                        .frame(height: 22.5)

                    Text("2명부터 30명까지")
                        .font(.system(size: 13, weight: .regular))
                        .foregroundStyle(StudentPalette.description)
                        .frame(height: 19.5)
                }

                Spacer()

                Text("\(capacity)명")
                    .font(.system(size: 22, weight: .heavy))
                    .monospacedDigit()
                    .foregroundStyle(StudentPalette.ink)
            }
            .tracking(-0.15)
            .accessibilityHidden(true)

            BattleCapacitySlider(value: $capacity, range: 2...30)
        }
        .padding(.top, 17)
        .padding(.horizontal, 21)
        .padding(.bottom, 19)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
