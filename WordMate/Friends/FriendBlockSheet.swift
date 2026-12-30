import SwiftUI

struct FriendBlockSheet: View {
    let name: String
    let onBlock: () -> Void
    let onCancel: () -> Void

    var body: some View {
        StudentConfirmSheet(
            title: "\(name)님을 차단할까요?",
            messages: [
                "친구와 친구 요청이 모두 끊기고,",
                "상대는 나에게 친구 요청·리액션을 보낼 수 없어요.",
                "상대에게 알림은 가지 않아요."
            ],
            confirmTitle: "차단",
            onConfirm: onBlock,
            onCancel: onCancel
        )
    }
}
