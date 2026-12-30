import SwiftUI

struct FriendRow<Actions: View>: View {
    let friend: Friend
    let onSelect: () -> Void
    @ViewBuilder let actions: Actions

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onSelect) {
                HStack(spacing: 12) {
                    StudentAvatarTile(size: 44, iconSize: 27)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(friend.name)
                            .font(.system(size: 15, weight: .bold))
                            .foregroundStyle(StudentPalette.ink)
                            .frame(height: 22.5)

                        Text(friend.detail)
                            .font(.system(size: 13, weight: .regular))
                            .foregroundStyle(StudentPalette.description)
                            .frame(height: 19.5)
                    }
                    .tracking(-0.15)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityElement(children: .combine)

            actions
        }
        .frame(height: 72)
    }
}
