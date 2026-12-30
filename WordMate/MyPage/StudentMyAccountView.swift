import SwiftUI

struct StudentMyAccountView: View {
    @State private var showsDevices = false
    private enum Sheet {
        case logout
        case withdraw
    }

    @State private var sheet: Sheet?
    @State private var notice: String?

    init(showsLogout: Bool = false, showsWithdraw: Bool = false) {
        _sheet = State(initialValue: showsLogout ? .logout : showsWithdraw ? .withdraw : nil)
    }

    var body: some View {
        StudentMySubpage(title: "계정", notice: $notice) {
            StudentMenuLink(title: "로그인 기기 관리", icon: .init(name: "MenuGearIcon"), value: "2대") {
                showsDevices = true
            }
            actionRow("로그아웃", icon: .init(name: "MenuLogoutIcon", x: 1.008, y: 2.31)) {
                sheet = .logout
            }
            actionRow("회원 탈퇴", icon: .init(name: "MenuLeaveIcon", x: 0.915, y: 2.519), showsDivider: false) {
                sheet = .withdraw
            }
        }
        .studentBottomSheetOverlay(isPresented: sheet != nil) {
            switch sheet {
            case .logout:
                LogoutSheet(onLogout: { close(notice: "로그아웃") }, onCancel: { sheet = nil })
            case .withdraw:
                WithdrawSheet(onWithdraw: { close(notice: "회원 탈퇴") }, onCancel: { sheet = nil })
            case nil:
                EmptyView()
            }
        }
        .fullScreenCover(isPresented: $showsDevices) {
            StudentLoginDevicesView()
        }
    }

    private func close(notice title: String) {
        sheet = nil
        notice = title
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
