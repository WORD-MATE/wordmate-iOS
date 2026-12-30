import SwiftUI

struct XPSummaryCard: View {
    private let earnedToday = 49
    private let dailyLimit = 500

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 4) {
                Text("누적 XP")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)

                Text("2,340")
                    .font(.system(size: 26, weight: .heavy))
                    .tracking(-0.78)
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 39)
            }

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("오늘 얻은 XP")
                    Spacer(minLength: 8)
                    Text("\(earnedToday) / \(dailyLimit)")
                        .fontWeight(.bold)
                }
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 19.5)

                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        StudentPalette.selected
                        StudentPalette.lime
                            .frame(width: geometry.size.width * CGFloat(earnedToday) / CGFloat(dailyLimit))
                    }
                }
                .frame(height: 4)
                .clipShape(RoundedRectangle(cornerRadius: 2))
                .accessibilityHidden(true)

                Text("하루에 받을 수 있는 XP는 최대 500이에요. 같은 친구와는 하루 3번까지만 대결 XP가 들어와요.")
                    .font(.system(size: 12, weight: .regular))
                    .lineSpacing(3.7)
                    .foregroundStyle(StudentPalette.muted)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(minHeight: 36)
            }
        }
        .tracking(-0.15)
        .padding(21)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
