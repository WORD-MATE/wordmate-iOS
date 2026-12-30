import SwiftUI

struct StudentMyActivityView: View {
    @State private var notice: String?

    var body: some View {
        StudentMySubpage(title: "활동", notice: $notice) {
            StudentMenuLink(title: "친구", icon: .init(name: "MenuFriendsIcon", x: 0.458, y: 3.802), value: "받은 요청 2") {
                notice = "친구"
            }
        }
    }
}

#Preview("활동 · 830:18139") {
    StudentMyActivityView()
}
