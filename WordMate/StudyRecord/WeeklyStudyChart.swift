import SwiftUI

struct WeeklyStudyChart: View {
    private let days = [("월", 32), ("화", 18), ("수", 0), ("목", 40), ("금", 24), ("토", 36), ("일", 0)]
    private let today = "토"
    private let barAreaHeight: CGFloat = 154

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("이번 주 학습량")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 27)
                .accessibilityAddTraits(.isHeader)

            Text("요일별 학습한 단어 수")
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(StudentPalette.description)
                .frame(height: 20)
                .padding(.top, 2)

            HStack(spacing: 8) {
                ForEach(days, id: \.0) { day, count in
                    column(day, count: count)
                }
            }
            .frame(height: 200)
            .padding(.top, 14)
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func column(_ day: String, count: Int) -> some View {
        let largest = days.map(\.1).max() ?? 1

        return VStack(spacing: 6) {
            Text(count > 0 ? "\(count)" : "")
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 16)

            UnevenRoundedRectangle(cornerRadii: RectangleCornerRadii(topLeading: 2, topTrailing: 2))
                .fill(day == today ? StudentPalette.lime : StudentPalette.selected)
                .frame(height: max(2, barAreaHeight * CGFloat(count) / CGFloat(max(largest, 1))))
                .frame(maxWidth: 36)
                .frame(height: barAreaHeight, alignment: .bottom)

            Text(day)
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(StudentPalette.description)
                .frame(height: 18)
        }
        .tracking(-0.15)
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(day)요일 \(count)단어")
    }
}
