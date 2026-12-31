import SwiftUI

struct FriendAchievements: View {
    private let achievements: [(String, AchievementIconKind)] = [
        ("첫걸음", .first),
        ("7일 연속 학습", .streak),
        ("30일 연속 학습", .streak),
        ("단어 100개", .words),
        ("단어 1000개", .words),
        ("오답 정복", .wrong),
        ("나만의 단어팩", .pack),
        ("첫 승리", .win),
        ("대결 10승", .battle)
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
                        AchievementIcon(kind: icon, size: 20)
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
