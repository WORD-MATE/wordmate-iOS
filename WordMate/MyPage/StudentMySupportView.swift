import SwiftUI

struct StudentMySupportView: View {
    @State private var notice: String?

    var body: some View {
        StudentMySubpage(title: "고객센터", notice: $notice) {
            StudentMenuLink(title: "공지사항", icon: .init(name: "MenuBellIcon"), value: "새 공지") {
                notice = "공지사항"
            }
            StudentMenuLink(title: "FAQ · 1:1 문의", icon: .init(name: "MenuInfoIcon")) {
                notice = "FAQ · 1:1 문의"
            }
        }
    }
}

#Preview("고객센터 · 830:18253") {
    StudentMySupportView()
}
