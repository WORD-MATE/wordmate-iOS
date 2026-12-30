import SwiftUI

struct StudentRankBadgesView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var period = "전체"
    @State private var representativeID = "10월 5주차 주간 상위 10%"
    @State private var notice: String?

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "랭킹 배지", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 24) {
                    RankBadgeSummary()

                    StudentSegmentedTabs(options: ["전체", "주간", "월간"], selection: $period, fillsWidth: true)

                    ForEach(months) { month in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(month.title)
                                .font(.system(size: 13, weight: .bold))
                                .tracking(-0.15)
                                .foregroundStyle(StudentPalette.muted)
                                .frame(height: 20)
                                .padding(.horizontal, 4)
                                .accessibilityAddTraits(.isHeader)

                            RankBadgeCard(badges: month.badges, representativeID: representativeID) {
                                representativeID = $0.id
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "마이")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }

    private var months: [RankBadgeMonth] {
        guard period != "전체" else { return RankBadgeMonth.samples }

        return RankBadgeMonth.samples.compactMap { month in
            let badges = month.badges.filter { $0.title.contains(period) }
            return badges.isEmpty ? nil : RankBadgeMonth(title: month.title, badges: badges)
        }
    }
}

#Preview("랭킹 배지 · 632:5172") {
    StudentRankBadgesView()
}
