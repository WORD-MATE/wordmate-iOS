import SwiftUI

struct TeacherStudentTable: View {
    let students: [TeacherStudent]
    let onSelect: (TeacherStudent) -> Void

    var body: some View {
        VStack(spacing: 0) {
            ForEach(students) { student in
                Button { onSelect(student) } label: { row(student) }
                    .buttonStyle(.plain)

                StudentPalette.border.frame(height: 1)
            }
        }
        .background(StudentPalette.card)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private func row(_ student: TeacherStudent) -> some View {
        HStack(spacing: 10) {
            Text("\(student.order)")
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(StudentPalette.muted)
                .frame(width: 20, alignment: .trailing)

            Image("TeacherStudentIcon")
                .frame(width: 30, height: 30)
                .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                Text(student.name)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 18.2)
                Text(student.number)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(StudentPalette.muted)
                    .frame(height: 15.6)
            }

            Spacer(minLength: 12)

            status(student)
        }
        .tracking(-0.15)
        .lineLimit(1)
        .padding(.horizontal, 15)
        .padding(.vertical, 10)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }

    private func status(_ student: TeacherStudent) -> some View {
        VStack(alignment: .trailing, spacing: 2) {
            if let accuracy = student.accuracy {
                Text("\(accuracy)%")
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 21)
            } else {
                Text("미참여")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 7)
                    .frame(height: 22)
                    .background(StudentPalette.destructive, in: RoundedRectangle(cornerRadius: 2))
            }

            Text(student.lastStudied)
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(student.accuracy == nil ? StudentPalette.destructive : StudentPalette.description)
                .frame(height: 18)
        }
    }
}
