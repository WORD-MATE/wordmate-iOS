import SwiftUI

struct LoginDeviceRow: View {
    let device: LoginDevice
    let onLogout: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            Image(device.icon)
                .resizable()
                .frame(width: device.iconSize.width, height: device.iconSize.height)
                .frame(width: 44, height: 44)
                .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 8) {
                    Text(device.name)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)

                    if device.isCurrent {
                        StudentTag(title: "이 기기", isAccent: true)
                    }
                }
                .frame(height: 23)

                Text(device.detail)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)
            }
            .tracking(-0.15)
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .combine)

            if !device.isCurrent {
                FriendActionButton(title: "로그아웃", action: onLogout)
            }
        }
        .frame(height: 72)
    }
}
