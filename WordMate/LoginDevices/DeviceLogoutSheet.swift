import SwiftUI

struct DeviceLogoutSheet: View {
    let device: LoginDevice
    let onLogout: () -> Void
    let onCancel: () -> Void

    var body: some View {
        StudentConfirmSheet(
            title: device.name.replacingOccurrences(of: " · ", with: "\n") + "에서 로그아웃할까요?",
            messages: ["지금 쓰고 있는 이 기기는 로그인 상태로 남아요."],
            confirmTitle: "로그아웃",
            confirmStyle: .primary,
            cancelStyle: .plain,
            onConfirm: onLogout,
            onCancel: onCancel
        )
    }
}

#Preview("특정 기기 로그아웃 · 635:11858") {
    DeviceLogoutSheet(device: LoginDevice.samples[1], onLogout: { }, onCancel: { })
}
