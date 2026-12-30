import SwiftUI

struct AchievementSummary: View {
    let achieved: Int
    let total: Int

    var body: some View {
        HStack(spacing: 24) {
            VStack(alignment: .leading, spacing: 4) {
                Text("달성한 업적")
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)

                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text("\(achieved)")
                        .font(.system(size: 26, weight: .heavy))
                        .foregroundStyle(StudentPalette.ink)
                    Text("/\(total)")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(StudentPalette.description)
                }
                .tracking(-0.78)
                .frame(height: 39)
            }
            .fixedSize()
            .accessibilityElement(children: .combine)

            VStack(alignment: .leading, spacing: 8) {
                AchievementProgressBar(fraction: CGFloat(achieved) / CGFloat(total), height: 8)

                Text("조건을 채우면 자동으로 받아요. 받은 업적은 프로필에서 다른 친구도 볼 수 있어요.")
                    .font(.system(size: 12, weight: .regular))
                    .tracking(-0.15)
                    .lineSpacing(3.7)
                    .foregroundStyle(StudentPalette.muted)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(minHeight: 36)
            }
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
