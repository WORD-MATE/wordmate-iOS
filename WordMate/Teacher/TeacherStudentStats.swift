import SwiftUI

struct TeacherStudentStats: View {
    let accuracy: Int
    let record: TeacherStudent.Record

    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                stat("학습 단어", value: record.words, unit: "개")
                stat("정답률", value: accuracy, unit: "%")
            }
            HStack(spacing: 16) {
                stat("연속 학습", value: record.streak, unit: "일")
                stat("대결 참여", value: record.battles, unit: "회")
            }
        }
    }

    private func stat(_ title: String, value: Int, unit: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            TeacherValue(value: value, unit: unit, valueSize: 22, unitSize: 14)
                .frame(height: 33)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}
