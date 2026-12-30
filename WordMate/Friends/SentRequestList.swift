import SwiftUI

struct SentRequestList: View {
    let onSelect: () -> Void
    let onCancel: () -> Void

    var body: some View {
        FriendList(friends: Friend.sent, onSelect: { _ in onSelect() }) { _ in
            FriendActionButton(title: "요청 취소", action: onCancel)
        }
    }
}
