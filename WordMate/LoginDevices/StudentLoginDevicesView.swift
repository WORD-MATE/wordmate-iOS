import SwiftUI

struct StudentLoginDevicesView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?

    @State private var devices = LoginDevice.samples
    @State private var deviceToLogOut: LoginDevice?
    @State private var showsLogoutOthers: Bool

    init(deviceToLogOut: LoginDevice? = nil, showsLogoutOthers: Bool = false) {
        _deviceToLogOut = State(initialValue: deviceToLogOut)
        _showsLogoutOthers = State(initialValue: showsLogoutOthers)
    }

    private var otherDeviceCount: Int { devices.filter { !$0.isCurrent }.count }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "로그인 기기 관리", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    Text("모르는 기기가 있으면 로그아웃해 주세요. 로그아웃한 기기는 다시 로그인해야 써요.")
                        .font(.system(size: 14, weight: .regular))
                        .tracking(-0.15)
                        .lineSpacing(4.3)
                        .foregroundStyle(StudentPalette.description)
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(minHeight: 42)

                    LoginDeviceList(
                        devices: devices,
                        onLogout: { deviceToLogOut = $0 },
                        onLogoutOthers: { showsLogoutOthers = true }
                    )
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentBottomSheetOverlay(isPresented: deviceToLogOut != nil) {
            if let device = deviceToLogOut {
                DeviceLogoutSheet(
                    device: device,
                    onLogout: {
                        devices.removeAll { $0.id == device.id }
                        deviceToLogOut = nil
                    },
                    onCancel: { deviceToLogOut = nil }
                )
            }
        }
        .studentBottomSheetOverlay(isPresented: showsLogoutOthers) {
            OtherDevicesLogoutSheet(
                deviceCount: otherDeviceCount,
                onLogout: {
                    devices.removeAll { !$0.isCurrent }
                    showsLogoutOthers = false
                },
                onCancel: { showsLogoutOthers = false }
            )
        }
        .studentNotice($notice)
    }
}

#Preview("로그인 기기 관리 · 635:11679") {
    StudentLoginDevicesView()
}
