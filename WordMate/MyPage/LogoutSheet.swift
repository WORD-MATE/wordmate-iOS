import SwiftUI

struct LogoutSheet: View {
    let onLogout: () -> Void
    let onCancel: () -> Void

    var body: some View {
        StudentConfirmSheet(
            title: "로그아웃할까요?",
            messages: ["학습 기록은 그대로 남아 있어요."],
            confirmTitle: "로그아웃",
            confirmStyle: .primary,
            onConfirm: onLogout,
            onCancel: onCancel
        )
    }
}

#Preview("로그아웃 · 635:13209") {
    LogoutSheet(onLogout: { }, onCancel: { })
}
