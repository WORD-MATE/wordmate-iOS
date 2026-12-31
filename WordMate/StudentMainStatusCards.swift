import SwiftUI

struct StudentMainStatusCards: View {
    var body: some View {
        HStack(spacing: 8) {
            card(title: "연속 학습", value: "7", unit: "일", icon: "StreakFireIcon")
            card(title: "실버", value: "Lv.12", icon: "SilverRankIcon", progress: 0.47)
            card(title: "오늘 XP", value: "86", unit: "/500", progress: 86 / 500)
        }
    }

    private func card(
        title: String,
        value: String,
        unit: String? = nil,
        icon: String? = nil,
        progress: Double? = nil
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 4) {
                if let icon {
                    Image(icon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 14, height: 14)
                        .accessibilityHidden(true)
                }
                Text(title)
                    .font(.system(size: 12, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.description)
            }
            .frame(height: 18)

            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value)
                    .font(.system(size: 20, weight: .heavy))
                    .tracking(-0.6)
                    .foregroundStyle(StudentPalette.ink)
                if let unit {
                    Text(unit)
                        .font(.system(size: 12, weight: .semibold))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.muted)
                }
            }
            .frame(height: 24)

            if let progress {
                StudentMainProgressBar(progress: progress)
            }
        }
        .lineLimit(1)
        .padding(15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 88, alignment: .top)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    StudentMainStatusCards()
        .padding(20)
}
