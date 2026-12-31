import SwiftUI

struct RankBadgeSummary: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            (
                Text("받은 배지 ")
                + Text("10").font(.system(size: 18, weight: .black))
                + Text("개")
            )
            .font(.system(size: 16, weight: .bold))
            .tracking(-0.15)
            .foregroundStyle(StudentPalette.ink)
            .frame(height: 27)
            .padding(.top, 14)
            .accessibilityAddTraits(.isHeader)

            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 6) {
                    RankBadgeCountChip(medal: .gold, title: "금", count: 1)
                    RankBadgeCountChip(medal: .silver, title: "은", count: 1)
                    RankBadgeCountChip(medal: .bronze, title: "동", count: 1)
                }
                RankBadgeCountChip(medal: .topTenPercent, title: "상위 10%", count: 7)
            }
            .padding(.top, 12)
            .padding(.bottom, 4)

            Text("누르면 대표 배지로 정해요. 대표 배지는 프로필과 랭킹 목록에 보여요.")
                .font(.system(size: 12, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .lineLimit(1)
                .minimumScaleFactor(0.85)
                .frame(height: 18)
                .padding(.top, 10)
        }
        .padding(.horizontal, 17)
        .padding(.top, 5)
        .padding(.bottom, 15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
