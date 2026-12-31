import SwiftUI

struct StudentRankingView: View {
    @State private var scope = "학교 전체"
    @State private var period = "주간"
    @State private var notice: String?

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "랭킹", onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 0) {
                    VStack(spacing: 12) {
                        StudentSegmentedTabs(
                            options: ["학교 전체", "2학년", "2학년 2반", "친구"],
                            selection: $scope,
                            fillsWidth: true
                        )
                        StudentSegmentedTabs(
                            options: ["주간", "월간", "전체"],
                            selection: $period,
                            fillsWidth: true
                        )
                    }
                    .padding(.bottom, 20)

                    RankingPodium(entries: RankingEntry.podium)
                        .padding(.bottom, 16)

                    list
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 24)
            }
            .scrollIndicators(.hidden)

            RankingMyBar()
            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "랭킹")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }

    private var list: some View {
        VStack(spacing: 0) {
            ForEach(RankingEntry.others) { entry in
                RankingRow(entry: entry)

                if entry.id != RankingEntry.others.last?.id {
                    StudentPalette.border.frame(height: 1)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 4)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}

#Preview("랭킹 · 626:12463") {
    StudentRankingView()
}
