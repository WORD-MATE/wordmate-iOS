import SwiftUI

struct TeacherParticipationChart: View {
    private struct Day: Identifiable {
        let label: String
        let rate: Int?

        var id: String { label }
    }

    private let days: [Day] = [
        .init(label: "월", rate: 72), .init(label: "화", rate: 64), .init(label: "수", rate: 58),
        .init(label: "목", rate: 81), .init(label: "금", rate: 77), .init(label: "오늘", rate: 41),
        .init(label: "일", rate: nil)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            TeacherSectionTitle(title: "요일별 참여율", detail: "이번 주 · 반 학생 중 학습한 비율")

            HStack(spacing: 8) {
                ForEach(days) { day in
                    column(day)
                }
            }
            .frame(height: 150)
        }
        .padding(21)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func column(_ day: Day) -> some View {
        VStack(spacing: 6) {
            Text(day.rate.map(String.init) ?? " ")
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 16.5)

            UnevenRoundedRectangle(cornerRadii: RectangleCornerRadii(topLeading: 2, topTrailing: 2))
                .fill(day.label == "오늘" ? StudentPalette.lime : StudentPalette.selected)
                .frame(width: 36, height: max(2, 104 * CGFloat(day.rate ?? 0) / 100))
                .frame(height: 104, alignment: .bottom)

            Text(day.label)
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(StudentPalette.description)
                .frame(height: 18)
        }
        .tracking(-0.15)
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(day.label)
        .accessibilityValue(day.rate.map { "\($0)%" } ?? "기록 없음")
    }
}
