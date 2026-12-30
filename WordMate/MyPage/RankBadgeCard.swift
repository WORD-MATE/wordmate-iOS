import SwiftUI

struct RankBadgeCard: View {
    let badges: [RankBadge]
    let representativeID: String
    let onSelect: (RankBadge) -> Void

    var body: some View {
        VStack(spacing: 0) {
            ForEach(badges) { badge in
                Button {
                    onSelect(badge)
                } label: {
                    row(badge)
                }
                .buttonStyle(.plain)
                .accessibilityElement(children: .combine)

                if badge.id != badges.last?.id {
                    StudentPalette.border.frame(height: 1)
                }
            }
        }
        .padding(.horizontal, 17)
        .padding(.vertical, 5)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func row(_ badge: RankBadge) -> some View {
        HStack(spacing: 12) {
            RankMedalIcon(medal: badge.medal, size: 28)
                .frame(width: 44, height: 44)
                .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 2) {
                Text(badge.title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 22.5)

                Text(badge.detail)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)
            }
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)

            if badge.id == representativeID {
                StudentTag(title: "대표", isAccent: true)
            }
        }
        .frame(height: 65)
        .contentShape(Rectangle())
    }
}
