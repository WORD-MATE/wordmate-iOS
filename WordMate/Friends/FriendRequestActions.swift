import SwiftUI

struct FriendRequestActions: View {
    let onAccept: () -> Void
    let onDecline: () -> Void

    var body: some View {
        HStack(spacing: 6) {
            FriendActionButton(title: "수락", isAccent: true, action: onAccept)
            FriendActionButton(title: "거절", action: onDecline)
        }
    }
}
