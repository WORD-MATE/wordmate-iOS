import SwiftUI

struct TeacherStudentFilters: View {
    @Binding var filter: TeacherStudent.Filter
    @Binding var query: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 6) {
                ForEach(TeacherStudent.Filter.allCases, id: \.self) { option in
                    chip(option)
                }
            }

            TextField(
                "이름·학번 검색",
                text: $query,
                prompt: Text("이름·학번 검색").foregroundStyle(StudentPalette.muted)
            )
            .font(.system(size: 14, weight: .regular))
            .foregroundStyle(StudentPalette.ink)
            .autocorrectionDisabled()
            .padding(.leading, 37)
            .padding(.trailing, 15)
            .frame(height: 38)
            .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
        }
    }

    private func chip(_ option: TeacherStudent.Filter) -> some View {
        let isSelected = option == filter

        return Button { filter = option } label: {
            HStack(spacing: 6) {
                Text(option.rawValue)
                Text("\(option.count)").opacity(0.6)
            }
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(isSelected ? Color.white : StudentPalette.description)
            .lineLimit(1)
            .fixedSize()
            .padding(.horizontal, 12)
            .frame(height: 34)
            .background(
                isSelected ? StudentPalette.ink : StudentPalette.control,
                in: RoundedRectangle(cornerRadius: 4)
            )
            .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
