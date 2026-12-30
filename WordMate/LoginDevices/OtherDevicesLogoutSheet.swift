import SwiftUI

struct OtherDevicesLogoutSheet: View {
    let deviceCount: Int
    let onLogout: () -> Void
    let onCancel: () -> Void

    var body: some View {
        StudentConfirmSheet(
            title: "다른 기기 \(deviceCount)대에서 로그아웃할까요?",
            messages: ["지금 쓰고 있는 이 기기는 로그인 상태로 남아요."],
            confirmTitle: "로그아웃",
            confirmStyle: .primary,
            cancelStyle: .plain,
            onConfirm: onLogout,
            onCancel: onCancel
        )
    }
}

#Preview("다른 기기 모두 로그아웃 · 635:12064") {
    OtherDevicesLogoutSheet(deviceCount: 1, onLogout: { }, onCancel: { })
}
