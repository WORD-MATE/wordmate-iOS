import SwiftUI

struct StudyRecordSummary: View {
    @State private var period = "주간"

    private let metrics = [("학습한 단어", "150", "개"), ("푼 문제", "212", "문제"), ("정답률", "82.1", "%")]

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("학습 요약")
                    .font(.system(size: 16, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.ink)
                    .fixedSize()
                    .accessibilityAddTraits(.isHeader)

                Spacer(minLength: 8)

                StudentSegmentedTabs(options: ["오늘", "주간", "월간", "전체"], selection: $period)
            }

            HStack(spacing: 8) {
                ForEach(metrics, id: \.0) { title, value, unit in
                    metric(title, value: value, unit: unit, showsDivider: title != metrics[0].0)
                }
            }
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func metric(_ title: String, value: String, unit: String, showsDivider: Bool) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(value)
                    .font(.system(size: 26, weight: .heavy))
                    .foregroundStyle(StudentPalette.ink)
                Text(unit)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(StudentPalette.description)
            }
            .tracking(-0.78)
            .frame(height: 39)
        }
        .lineLimit(1)
        .padding(.leading, showsDivider ? 17 : 0)
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay(alignment: .leading) {
            if showsDivider {
                StudentPalette.border.frame(width: 1)
            }
        }
        .accessibilityElement(children: .combine)
    }
}
