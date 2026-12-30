import SwiftUI

struct FriendWeeklyRanking: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("이번 주 랭킹")
                .font(.system(size: 16, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 24)
                .accessibilityAddTraits(.isHeader)

            HStack(spacing: 12) {
                stat("학교 순위", value: "2위")
                stat("이번 주 XP", value: "1,732")
            }
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func stat(_ title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            Text(value)
                .font(.system(size: 26, weight: .heavy))
                .tracking(-0.78)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 39)
        }
        .lineLimit(1)
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}
