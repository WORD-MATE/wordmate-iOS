import SwiftUI

struct BattleRecordSummary: View {
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            stat("대결", value: "4")
            stat("승률", value: "33", unit: "%")
            stat("평균 정답률", value: "78", unit: "%")
        }
        .padding(.bottom, 16)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(StudentPalette.border)
                .frame(height: 1)
        }
    }

    private func stat(_ title: String, value: String, unit: String? = nil) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            HStack(alignment: .firstTextBaseline, spacing: 3) {
                Text(value)
                    .font(.system(size: 22, weight: .heavy))
                    .tracking(-0.66)
                    .foregroundStyle(StudentPalette.ink)

                if let unit {
                    Text(unit)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(StudentPalette.description)
                }
            }
            .frame(height: 33)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}
