import SwiftUI

struct StudentMyPageView: View {
    @State private var page: MyPage?
    @State private var notice: String?

    private enum MyPage: String, Identifiable {
        case study, activity, settings, account, support, badges

        var id: String { rawValue }
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "마이페이지", onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 32) {
                    profileCard
                    badges
                    menu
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
        .fullScreenCover(item: $page) { page in
            switch page {
            case .study: StudentMyStudyView()
            case .activity: StudentMyActivityView()
            case .settings: StudentMySettingsView()
            case .account: StudentMyAccountView()
            case .support: StudentMySupportView()
            case .badges: StudentRankBadgesView()
            }
        }
        .studentNotice($notice)
    }

    private var profileCard: some View {
        VStack(spacing: 24) {
            MyProfileHeader { notice = "프로필 사진 바꾸기" }
            MyLevelProgress { notice = "XP 내역" }
            MyActivityTiles { notice = $0 }
        }
        .padding(25)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var badges: some View {
        VStack(spacing: 8) {
            HStack {
                Text("랭킹 배지")
                    .font(.system(size: 13, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.muted)
                    .accessibilityAddTraits(.isHeader)

                Spacer(minLength: 8)

                StudentMoreLink(title: "전체 보기") { page = .badges }
            }
            .padding(.horizontal, 4)

            RankBadgeCard(badges: RankBadge.recent, representativeID: "10월 3주차 주간 동") {
                notice = $0.title
            }
        }
    }

    private var menu: some View {
        StudentMenuCard {
            StudentMenuLink(title: "학습", icon: .init(name: "MenuStudyIcon"), value: "학습 기록 · 오답노트 · 오늘의 문장") {
                page = .study
            }
            StudentMenuLink(title: "활동", icon: .init(name: "MenuStarIcon"), value: "친구 · 업적 · XP 내역") {
                page = .activity
            }
            StudentMenuLink(title: "설정", icon: .init(name: "MenuGearIcon"), value: "화면 · 알림 · 소리") {
                page = .settings
            }
            StudentMenuLink(title: "계정", icon: .init(name: "MenuPersonIcon"), value: "로그인 기기 · 로그아웃") {
                page = .account
            }
            StudentMenuLink(
                title: "고객센터", icon: .init(name: "MenuInfoIcon"), value: "공지 · FAQ · 약관", showsDivider: false
            ) {
                page = .support
            }
        }
    }
}

#Preview("마이페이지 · 830:17274") {
    StudentMyPageView()
}
