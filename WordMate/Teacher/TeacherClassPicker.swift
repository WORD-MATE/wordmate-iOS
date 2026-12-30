import SwiftUI

struct TeacherClassPicker: View {
    let selection: Set<TeacherClass>
    let onToggle: (TeacherClass) -> Void
    let onSelectAll: () -> Void

    private var rows: [[TeacherClass]] {
        stride(from: 0, to: TeacherClass.all.count, by: 3).map {
            Array(TeacherClass.all[$0..<min($0 + 3, TeacherClass.all.count)])
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                HStack(spacing: 8) {
                    Text("반 선택")
                        .font(.system(size: 16, weight: .heavy))
                        .foregroundStyle(StudentPalette.ink)
                        .accessibilityAddTraits(.isHeader)
                    Text("\(selection.count)/\(TeacherClass.all.count)")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(StudentPalette.muted)
                }
                .tracking(-0.15)

                Spacer(minLength: 8)

                Button("전체 선택", action: onSelectAll)
                    .buttonStyle(.plain)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(StudentPalette.muted)
            }
            .frame(height: 24)

            VStack(alignment: .leading, spacing: 8) {
                ForEach(rows, id: \.self) { row in
                    HStack(spacing: 8) {
                        ForEach(row) { teacherClass in
                            TeacherClassChip(
                                title: teacherClass.name,
                                isSelected: selection.contains(teacherClass)
                            ) {
                                onToggle(teacherClass)
                            }
                        }
                    }
                }
            }
        }
    }
}
