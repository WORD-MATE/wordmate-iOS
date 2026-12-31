import SwiftUI

struct FriendProfileCard: View {
    let onUnfriend: () -> Void
    let onBlock: () -> Void
    let onReport: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack(spacing: 18) {
                StudentAvatarTile(size: 72, iconSize: 45)

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 8) {
                        Text("한국")
                            .font(.system(size: 24, weight: .heavy))
                            .tracking(-0.72)
                            .foregroundStyle(StudentPalette.ink)
                            .accessibilityAddTraits(.isHeader)

                        StudentTag(title: "친구")
                            .offset(y: 2)
                    }
                    .frame(height: 36)

                    Text("1학년 3반 · Lv.23 골드")
                        .font(.system(size: 15, weight: .regular))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.description)
                        .frame(height: 22.5)

                    StudentTag(title: "9월 월간 금", medal: .gold)
                        .padding(.top, 6)
                }
                .lineLimit(1)
            }

            HStack(spacing: 8) {
                FriendProfileButton(title: "친구", icon: "FriendCheckIcon", action: onUnfriend)
                FriendProfileButton(title: "차단", action: onBlock)
                FriendProfileButton(title: "신고", isPlain: true, action: onReport)
            }
        }
        .padding(25)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
