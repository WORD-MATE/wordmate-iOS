import SwiftUI

struct StudentMyAccountView: View {
    @State private var showsDevices = false
    @State private var showsWithdraw: Bool
    @State private var notice: String?

    init(showsWithdraw: Bool = false) {
        _showsWithdraw = State(initialValue: showsWithdraw)
    }

    var body: some View {
        StudentMySubpage(title: "계정", notice: $notice) {
            StudentMenuLink(title: "로그인 기기 관리", icon: .init(name: "MenuGearIcon"), value: "2대") {
                showsDevices = true
            }
            actionRow("로그아웃", icon: .init(name: "MenuLogoutIcon", x: 1.008, y: 2.31)) {
                notice = "로그아웃"
            }
            actionRow("회원 탈퇴", icon: .init(name: "MenuLeaveIcon", x: 0.915, y: 2.519), showsDivider: false) {
                showsWithdraw = true
            }
        }
        .studentBottomSheetOverlay(isPresented: showsWithdraw) {
            WithdrawSheet(
                onWithdraw: {
                    showsWithdraw = false
                    notice = "회원 탈퇴"
                },
                onCancel: { showsWithdraw = false }
            )
        }
        .fullScreenCover(isPresented: $showsDevices) {
            StudentLoginDevicesView()
        }
    }

    private func actionRow(
        _ title: String,
        icon: StudentMenuIcon,
        showsDivider: Bool = true,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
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
