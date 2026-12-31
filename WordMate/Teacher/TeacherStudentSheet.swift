import SwiftUI

struct TeacherStudentSheet: View {
    let student: TeacherStudent
    let className: String
    let onClose: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StudentSheetTitle(student.name)

            Text("\(className) \(student.order)번 · \(student.number) · 최근 학습 \(student.lastStudied)")
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .lineLimit(1)
                .frame(height: 19.5)
                .padding(.top, 2)

            if let accuracy = student.accuracy, let record = student.record {
                TeacherStudentStats(accuracy: accuracy, record: record)
                    .padding(.top, 16)

                TeacherStudentMissedWords(words: record.missedWords)
                    .padding(.top, 20)
            } else {
                TeacherEmptyRecord()
                    .padding(.top, 20)
            }

            Button(action: onClose) {
                StudentSheetActionLabel("닫기", style: .secondary)
            }
            .buttonStyle(.plain)
            .padding(.top, 24)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .studentSheetSurface()
    }
}

#Preview("열심히 하는 사람 · 932:24889") {
    TeacherStudentSheet(student: TeacherStudent.samples[0], className: "1학년 3반") { }
}

#Preview("안하는 사람 · 932:23724") {
    TeacherStudentSheet(student: TeacherStudent.samples[1], className: "1학년 3반") { }
}
