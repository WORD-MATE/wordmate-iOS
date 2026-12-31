import SwiftUI

struct BlockedNotice: View {
    var body: some View {
        Text("차단한 사용자는 나에게 친구 요청·리액션을 보낼 수 없고, 빠른 대결 매칭에서도 되도록 만나지 않아요.")
            .font(.system(size: 12, weight: .regular))
            .tracking(-0.15)
            .lineSpacing(3.7)
            .foregroundStyle(StudentPalette.muted)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, minHeight: 36, alignment: .leading)
            .padding(.top, 12)
            .padding(.bottom, 4)
    }
}
