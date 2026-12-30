import SwiftUI

struct StudentMyAccountView: View {
    @State private var notice: String?

    var body: some View {
        StudentMySubpage(title: "계정", notice: $notice) {
            StudentMenuLink(title: "로그인 기기 관리", icon: .init(name: "MenuGearIcon"), value: "2대") {
                notice = "로그인 기기 관리"
            }
        }
    }
}

#Preview("계정 · 830:18215") {
    StudentMyAccountView()
}
