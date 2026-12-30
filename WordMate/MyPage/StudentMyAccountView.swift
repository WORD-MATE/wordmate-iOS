import SwiftUI

struct StudentMyAccountView: View {
    @State private var showsDevices = false
    @State private var notice: String?

    var body: some View {
        StudentMySubpage(title: "계정", notice: $notice) {
            StudentMenuLink(title: "로그인 기기 관리", icon: .init(name: "MenuGearIcon"), value: "2대") {
                showsDevices = true
            }
            actionRow("로그아웃", icon: .init(name: "MenuLogoutIcon", x: 1.008, y: 2.31))
            actionRow("회원 탈퇴", icon: .init(name: "MenuLeaveIcon", x: 0.915, y: 2.519), showsDivider: false)
        }
        .fullScreenCover(isPresented: $showsDevices) {
            StudentLoginDevicesView()
        }
    }

    private func actionRow(_ title: String, icon: StudentMenuIcon, showsDivider: Bool = true) -> some View {
        Button {
            notice = title
        } label: {
            StudentMenuRow(title: title, showsDivider: showsDivider) {
                icon
            } trailing: {
                EmptyView()
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview("계정 · 830:18215") {
    StudentMyAccountView()
}
