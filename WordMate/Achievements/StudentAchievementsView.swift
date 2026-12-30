import SwiftUI

struct StudentAchievementsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var filter = "전체"
    @State private var notice: String?

    private let achievements = Achievement.samples

    private var achievedCount: Int { achievements.filter(\.isAchieved).count }
    private var achievedTab: String { "달성 \(achievedCount)" }
    private var progressTab: String { "진행 중 \(achievements.count - achievedCount)" }

    private var visibleAchievements: [Achievement] {
        switch filter {
        case achievedTab: achievements.filter(\.isAchieved)
        case progressTab: achievements.filter { !$0.isAchieved }
        default: achievements
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "업적", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 0) {
                    AchievementSummary(achieved: achievedCount, total: achievements.count)

                    StudentSegmentedTabs(
                        options: ["전체", achievedTab, progressTab],
                        selection: $filter,
                        fillsWidth: true
                    )
                    .padding(.top, 16)

                    VStack(spacing: 12) {
                        ForEach(visibleAchievements) { achievement in
                            AchievementCard(achievement: achievement)
                        }
                    }
                    .padding(.top, 20)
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
}

#Preview("업적 · 635:10300") {
    StudentAchievementsView()
}
