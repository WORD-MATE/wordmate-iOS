import SwiftUI

struct StudentHelpView: View {
    private static let faqTab = "자주 묻는 질문"
    private static let inquiryTab = "1:1 문의 2"

    @Environment(\.dismiss) private var dismiss
    @State private var tab = Self.faqTab
    @State private var notice: String?

    private var tabSelection: Binding<String> {
        Binding(
            get: { tab },
            set: { newTab in
                if newTab == Self.inquiryTab {
                    notice = "1:1 문의"
                } else {
                    tab = newTab
                }
            }
        )
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "FAQ · 1:1 문의", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 20) {
                    StudentSegmentedTabs(
                        options: [Self.faqTab, Self.inquiryTab],
                        selection: tabSelection,
                        fillsWidth: true
                    )

                    FAQSection(
                        onSelect: { _ in notice = "FAQ 답변" },
                        onInquiry: { tabSelection.wrappedValue = Self.inquiryTab }
                    )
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

#Preview("FAQ · 635:14480") {
    StudentHelpView()
}
