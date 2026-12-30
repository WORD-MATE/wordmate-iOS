import SwiftUI

struct DailyCompleteActions: View {
    let onHome: () -> Void
    let onReview: () -> Void

    var body: some View {
        VStack(spacing: 8) {
            DailyActionButton(title: "홈으로", action: onHome)
            DailyActionButton(title: "문장 다시 보기", isAccent: false, action: onReview)
        }
        .padding(.horizontal, 4)
    }
}
