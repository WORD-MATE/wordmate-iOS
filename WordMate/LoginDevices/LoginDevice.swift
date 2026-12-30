import CoreGraphics

struct LoginDevice: Identifiable {
    let name: String
    let detail: String
    let icon: String
    let iconSize: CGSize
    let isCurrent: Bool

    var id: String { name }

    static let samples: [LoginDevice] = [
        .init(name: "Windows · Chrome", detail: "웹 · 지금 사용 중", icon: "DeviceMonitorIcon",
              iconSize: CGSize(width: 21, height: 19.803), isCurrent: true),
        .init(name: "iPhone 15 · WORD MATE 앱", detail: "iOS · 마지막 접속 10시간 전", icon: "DevicePhoneIcon",
              iconSize: CGSize(width: 16.01, height: 20.01), isCurrent: false)
    ]
}
