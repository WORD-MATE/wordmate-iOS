import SwiftUI

struct BlockedProfileMessage: View {
    var body: some View {
        VStack(spacing: 0) {
            Text("차단한 사용자예요.")
                .frame(height: 22.5)
            Text("차단을 풀면 프로필과 업적을 다시 볼 수 있어요.")
                .frame(height: 22.5)
        }
        .font(.system(size: 15, weight: .regular))
        .tracking(-0.15)
        .foregroundStyle(StudentPalette.description)
        .lineLimit(1)
        .minimumScaleFactor(0.85)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
    }
}
