import SwiftUI

struct LoginDeviceList: View {
    let devices: [LoginDevice]
    let onLogout: (LoginDevice) -> Void
    let onLogoutOthers: () -> Void

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text("로그인된 기기 \(devices.count)대")
                    .foregroundStyle(StudentPalette.muted)
                    .padding(.leading, 4)
                    .accessibilityAddTraits(.isHeader)

                Spacer(minLength: 8)

                Button(action: onLogoutOthers) {
                    Text("다른 기기 모두 로그아웃")
                        .foregroundStyle(StudentPalette.destructive)
                        .frame(height: 27.5)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
            .font(.system(size: 13, weight: .bold))
            .lineLimit(1)

            VStack(spacing: 0) {
                ForEach(devices) { device in
                    LoginDeviceRow(device: device) { onLogout(device) }

                    if device.id != devices.last?.id {
                        StudentPalette.border.frame(height: 1)
                    }
                }
            }
            .padding(.horizontal, 21)
            .padding(.vertical, 5)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
    }
}
