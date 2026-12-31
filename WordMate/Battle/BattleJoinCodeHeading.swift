import SwiftUI

struct BattleJoinCodeHeading: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("참가 코드를 입력하세요")
                .font(.system(size: 24, weight: .heavy))
                .tracking(-0.72)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 36)
                .accessibilityAddTraits(.isHeader)

            Text("친구나 선생님이 알려준 6자리 코드")
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 22.5)
        }
        .lineLimit(1)
    }
}
