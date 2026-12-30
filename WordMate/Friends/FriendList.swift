import SwiftUI

struct FriendList<Actions: View>: View {
    let friends: [Friend]
    let onSelect: (Friend) -> Void
    @ViewBuilder let actions: (Friend) -> Actions

    var body: some View {
        VStack(spacing: 0) {
            ForEach(friends) { friend in
                FriendRow(friend: friend, onSelect: { onSelect(friend) }) {
                    actions(friend)
                }

                if friend.id != friends.last?.id {
                    StudentPalette.border.frame(height: 1)
                }
            }
        }
    }
}
