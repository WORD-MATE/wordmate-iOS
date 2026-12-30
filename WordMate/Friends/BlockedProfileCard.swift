import SwiftUI

struct BlockedProfileCard: View {
    let onUnblock: () -> Void
    let onReport: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack(spacing: 18) {
                StudentAvatarTile(size: 72, iconSize: 45)

                VStack(alignment: .leading, spacing: 2) {
                    Text("한국")
                        .font(.system(size: 24, weight: .heavy))
                        .tracking(-0.72)
                        .foregroundStyle(StudentPalette.ink)
                        .frame(height: 36)
                        .accessibilityAddTraits(.isHeader)

                    Text("1학년 4반 · Lv.23 골드")
                        .font(.system(size: 15, weight: .regular))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.description)
                        .frame(height: 22.5)
                }
                .lineLimit(1)
            }

            HStack(spacing: 8) {
                FriendProfileButton(title: "차단 해제", action: onUnblock)
                FriendProfileButton(title: "신고", isPlain: true, action: onReport)
            }
        }
        .padding(25)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
