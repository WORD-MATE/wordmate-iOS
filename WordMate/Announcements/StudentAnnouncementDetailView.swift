import SwiftUI

struct StudentAnnouncementDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?

    let announcement: Announcement

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "공지사항", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 24) {
                    AnnouncementHeader(announcement: announcement)

                    if let text = announcement.body {
                        AnnouncementBody(text: text)
                    }
                }
                .padding(.horizontal, 20)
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

#Preview("공지 상세 · 635:14348") {
    StudentAnnouncementDetailView(announcement: Announcement.samples[0])
}
