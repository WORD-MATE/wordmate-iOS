import SwiftUI

struct FriendSearchPanel: View {
    @Binding var query: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("친구 찾기")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 24)
                .accessibilityAddTraits(.isHeader)

            BattlePackSearchField(text: $query, placeholder: "이름 또는 학번 (예: 2201)")

            VStack(alignment: .leading, spacing: 0) {
                Text("같은 학교 학생만 찾을 수 있어요.")
                    .frame(height: 19.5)
                Text("상대가 수락하면 친구 랭킹에서 함께 보여요.")
                    .frame(height: 19.5)
            }
            .font(.system(size: 13, weight: .regular))
            .foregroundStyle(StudentPalette.muted)
        }
        .tracking(-0.15)
        .lineLimit(1)
        .padding(21)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
