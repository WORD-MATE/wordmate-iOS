import SwiftUI

struct ReceivedRequestList: View {
    let onSelect: () -> Void
    let onAction: (String) -> Void

    var body: some View {
        FriendList(friends: Friend.received, onSelect: { _ in onSelect() }) { _ in
            FriendRequestActions(
                onAccept: { onAction("친구 요청 수락") },
                onDecline: { onAction("친구 요청 거절") }
            )
        }
    }
}
