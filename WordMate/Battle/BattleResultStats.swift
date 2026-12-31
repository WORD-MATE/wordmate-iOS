import SwiftUI

struct BattleResultStats: View {
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            stat("내 점수", value: "1,320")
            stat("정답", value: "9", unit: "/10")
            stat("획득 XP", value: "+30")
        }
        .padding(18)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func stat(_ title: String, value: String, unit: String? = nil) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value)
                    .font(.system(size: 26, weight: .heavy))
                    .tracking(-0.78)
                    .foregroundStyle(StudentPalette.ink)

                if let unit {
                    Text(unit)
                        .font(.system(size: 14, weight: .semibold))
                        .tracking(-0.78)
                        .foregroundStyle(StudentPalette.description)
                }
            }
            .frame(height: 39)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}
