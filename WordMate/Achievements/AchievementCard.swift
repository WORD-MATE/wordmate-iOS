import SwiftUI

struct AchievementCard: View {
    let achievement: Achievement

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(achievement.icon)
                .resizable()
                .frame(width: achievement.iconSize.width, height: achievement.iconSize.height)
                .opacity(achievement.dimsIcon ? 0.45 : 1)
                .frame(width: 48, height: 48)
                .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 4) {
                HStack(alignment: .firstTextBaseline, spacing: 5) {
                    Text(achievement.title)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)
                    Text(achievement.category)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(StudentPalette.muted)
                }
                .frame(height: 22.5)

                Text(achievement.detail)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)

                status
            }
            .tracking(-0.15)
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(19)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var status: some View {
        switch achievement.status {
        case .achieved(let date):
            Text("\(date) 달성")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(StudentPalette.description)
                .frame(height: 18)
                .padding(.top, 4)
        case .inProgress(let current, let goal):
            HStack(spacing: 10) {
                AchievementProgressBar(fraction: CGFloat(current) / CGFloat(goal), height: 4)
                Text("\(current.formatted())/\(goal.formatted())")
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .fixedSize()
            }
            .frame(height: 18)
            .padding(.top, 6)
        }
    }
}
