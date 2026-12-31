import SwiftUI

struct StudentMySupportView: View {
    @State private var showsAnnouncements = false
    @State private var showsHelp = false
    @State private var showsTerms = false
    @State private var notice: String?

    var body: some View {
        StudentMySubpage(title: "고객센터", notice: $notice) {
            StudentMenuLink(title: "공지사항", icon: .init(name: "MenuBellIcon"), value: "새 공지") {
                showsAnnouncements = true
            }
            StudentMenuLink(title: "FAQ · 1:1 문의", icon: .init(name: "MenuInfoIcon")) {
                showsHelp = true
            }
            StudentMenuLink(
                title: "약관 · 개인정보처리방침", icon: .init(name: "MenuBookIcon", x: 0.917, y: 3.368), showsDivider: false
            ) {
                showsTerms = true
            }
        }
        .fullScreenCover(isPresented: $showsTerms) {
            StudentTermsView()
        }
        .fullScreenCover(isPresented: $showsHelp) {
            StudentHelpView()
        }
        .fullScreenCover(isPresented: $showsAnnouncements) {
            StudentAnnouncementsView()
        }
    }
}

#Preview("고객센터 · 830:18253") {
    StudentMySupportView()
}
