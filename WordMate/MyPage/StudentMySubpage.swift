import SwiftUI

/// 마이페이지 메뉴에서 들어가는 화면의 공통 틀입니다.
struct StudentMySubpage<Content: View>: View {
    @Environment(\.dismiss) private var dismiss

    let title: String
    @Binding var notice: String?
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(
                title: title,
                titleFont: .system(size: 15, weight: .semibold),
                onBack: { dismiss() },
                onNotification: { notice = "알림" }
            )

            ScrollView {
                StudentMenuCard { content }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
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
