import SwiftUI

struct DailyCompleteSummary: View {
    var body: some View {
        VStack(spacing: 10) {
            Image("DailyCompleteIcon")
                .frame(width: 80, height: 80)
                .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 8))
                .padding(.bottom, 8)
                .accessibilityHidden(true)

            Text("오늘의 문장 완료!")
                .font(.system(size: 28, weight: .heavy))
                .tracking(-0.98)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 42)
                .accessibilityAddTraits(.isHeader)

            Text("3문제 중 1문제를 맞혔어요")
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 22.5)

            Text("+10 XP")
                .font(.system(size: 26, weight: .heavy))
                .tracking(-0.78)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 39)
                .background(alignment: .bottom) {
                    StudentPalette.lime.frame(height: 15.6)
                }

            Text("7일 연속 참여 중이에요")
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 19.5)
        }
        .lineLimit(1)
        .frame(maxWidth: .infinity)
    }
}
