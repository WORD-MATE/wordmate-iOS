import SwiftUI

struct TeacherMetrics: View {
    let onShowAbsent: () -> Void

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                card("이번 주 참여율", value: 78, unit: "%") { note("14/18명 학습") }
                card("평균 정답률", value: 79, unit: "%") { change }
            }

            HStack(spacing: 8) {
                card("1인당 학습 단어", value: 187, unit: "개") { note("오늘 1명 학습") }

                Button(action: onShowAbsent) {
                    card("미참여", value: 4, unit: "명", color: StudentPalette.destructive) { note("학생 보기") }
                        .contentShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var change: some View {
        HStack(spacing: 2) {
            Image("TeacherIncreaseIcon")
                .frame(width: 11, height: 18)
                .accessibilityLabel("상승")
            Text("3%p 지난주 대비")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(Color(red: 31 / 255, green: 102 / 255, blue: 224 / 255))
        }
    }

    private func note(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 12, weight: .regular))
            .tracking(-0.15)
            .foregroundStyle(StudentPalette.muted)
    }

    private func card<Note: View>(
        _ title: String,
        value: Int,
        unit: String,
        color: Color = StudentPalette.ink,
        @ViewBuilder note: () -> Note
    ) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            TeacherValue(value: value, unit: unit, valueSize: 24, unitSize: 14, color: color)
                .frame(height: 36)

            note()
                .frame(height: 18)
        }
        .lineLimit(1)
        .padding(17)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        .accessibilityElement(children: .combine)
    }
}
