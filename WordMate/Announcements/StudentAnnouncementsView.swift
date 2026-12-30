import SwiftUI

struct StudentAnnouncementsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "공지사항", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 0) {
                    ForEach(Announcement.samples) { announcement in
                        AnnouncementRow(announcement: announcement) { notice = "공지 상세" }
                    }
                }
                .padding(.horizontal, 21)
                .padding(.vertical, 5)
                .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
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

#Preview("공지 목록 · 635:14172") {
    StudentAnnouncementsView()
}
