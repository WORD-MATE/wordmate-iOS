import SwiftUI

struct StudentHelpView: View {
    private static let faqTab = "자주 묻는 질문"
    private static let inquiryTab = "1:1 문의 \(Inquiry.samples.count)"

    @Environment(\.dismiss) private var dismiss
    @State private var tab: String
    @State private var isWriting: Bool
    @State private var draft: InquiryDraft
    @State private var notice: String?

    private let showsCategories: Bool

    init(
        startsInquiry: Bool = false,
        startsWriting: Bool = false,
        showsCategories: Bool = false,
        draft: InquiryDraft = InquiryDraft()
    ) {
        _isWriting = State(initialValue: startsWriting)
        _draft = State(initialValue: draft)
        self.showsCategories = showsCategories
        _tab = State(initialValue: startsInquiry ? Self.inquiryTab : Self.faqTab)
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "FAQ · 1:1 문의", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 20) {
                    StudentSegmentedTabs(
                        options: [Self.faqTab, Self.inquiryTab],
                        selection: $tab,
                        fillsWidth: true
                    )

                    if tab == Self.faqTab {
                        FAQSection(
                            onSelect: { _ in notice = "FAQ 답변" },
                            onInquiry: {
                                isWriting = true
                                tab = Self.inquiryTab
                            }
                        )
                    } else if !isWriting {
                        InquiryHistory(
                            inquiries: Inquiry.samples,
                            onWrite: { isWriting = true },
                            onSelectWithoutBody: { notice = "문의 내용" }
                        )
                    } else {
                        InquiryForm(
                            draft: $draft,
                            showsCategories: showsCategories,
                            onSend: { notice = "문의 보내기" },
                            onCancel: {
                                draft = InquiryDraft()
                                isWriting = false
                            }
                        )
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

#Preview("FAQ · 635:14480") {
    StudentHelpView()
}

#Preview("문의 작성 · 635:14706") {
    StudentHelpView(startsInquiry: true, startsWriting: true)
}

#Preview("문의 유형 · 635:14866") {
    StudentHelpView(startsInquiry: true, startsWriting: true, showsCategories: true)
}

#Preview("보내기 활성 · 635:15051") {
    StudentHelpView(startsInquiry: true, startsWriting: true, draft: .sample)
}

#Preview("문의 답변 · 635:15213") {
    StudentHelpView(startsInquiry: true)
}
