import SwiftUI

struct WithdrawSheet: View {
    let onWithdraw: () -> Void
    let onCancel: () -> Void

    var body: some View {
        StudentConfirmSheet(
            title: "정말 탈퇴할까요?",
            messages: [
                "학습 기록, 오답노트, 내 단어팩, XP와 랭킹 정보가 모두 삭제되고 되돌릴 수 없어요. "
                    + "같은 DataGSM 계정으로 다시 로그인하면 새 계정으로 시작해요."
            ],
            confirmTitle: "탈퇴하기",
            wrapsMessages: true,
            onConfirm: onWithdraw,
            onCancel: onCancel
        )
    }
}

#Preview("회원 탈퇴 · 635:12270") {
    WithdrawSheet(onWithdraw: { }, onCancel: { })
}
