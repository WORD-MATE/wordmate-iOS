import SwiftUI

struct FriendAchievements: View {
    private let achievements = [
        ("첫걸음", "AchievementFirstIcon"),
        ("7일 연속 학습", "AchievementStreakIcon"),
        ("30일 연속 학습", "AchievementStreakIcon"),
        ("단어 100개", "AchievementWordsIcon"),
        ("단어 1000개", "AchievementWordsIcon"),
        ("오답 정복", "AchievementWrongIcon"),
        ("나만의 단어팩", "AchievementPackIcon"),
        ("첫 승리", "AchievementWinIcon"),
        ("대결 10승", "AchievementBattleIcon")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("업적 \(achievements.count)")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 19.5)
                .padding(.horizontal, 4)
                .accessibilityAddTraits(.isHeader)

            WordFlowLayout(spacing: 7.5, lineSpacing: 8) {
                ForEach(achievements, id: \.0) { title, icon in
                    HStack(spacing: 6) {
                        Image(icon)
                            .resizable()
                            .frame(width: 20, height: 20)
                            .accessibilityHidden(true)

                        Text(title)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(StudentPalette.ink)
                            .lineLimit(1)
                    }
                    .padding(.leading, 8)
                    .padding(.trailing, 12)
                    .frame(height: 36)
                    .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 4))
                }
            }
            .padding(21)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
        .tracking(-0.15)
    }
}
