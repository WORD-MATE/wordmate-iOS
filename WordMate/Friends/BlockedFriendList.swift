import SwiftUI

struct BlockedFriendList: View {
    let onSelect: () -> Void
    let onUnblock: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            BlockedNotice()

            FriendList(friends: Friend.blocked, onSelect: { _ in onSelect() }) { _ in
                FriendActionButton(title: "차단 해제", action: onUnblock)
            }
        }
    }
}
