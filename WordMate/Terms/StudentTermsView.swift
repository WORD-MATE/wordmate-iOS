import SwiftUI

struct StudentTermsView: View {
    private static let termsTab = "이용약관"
    private static let privacyTab = "개인정보처리방침"

    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?

    private let article = TermsArticle.service

    /// 개인정보처리방침은 본문 디자인이 없어 안내만 띄웁니다.
    private var tabSelection: Binding<String> {
        Binding(
            get: { Self.termsTab },
            set: { if $0 == Self.privacyTab { notice = $0 } }
        )
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "약관 · 개인정보처리방침", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 24) {
                    VStack(spacing: 20) {
                        StudentSegmentedTabs(
                            options: [Self.termsTab, Self.privacyTab],
                            selection: tabSelection,
                            fillsWidth: true
                        )

                        TermsHeader(title: article.title, version: article.version)
                    }

                    ForEach(article.sections) { section in
                        TermsSectionView(section: section)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }
}

#Preview("약관 · 635:15432") {
    StudentTermsView()
}
