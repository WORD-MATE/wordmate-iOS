import SwiftUI

struct TeacherClassChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                mark
                    .frame(width: 20, height: 20)

                Text(title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(isSelected ? StudentPalette.ink : StudentPalette.description)
                    .lineLimit(1)
                    .fixedSize()
            }
            .padding(.leading, 12)
            .padding(.trailing, 16)
            .frame(height: 44)
            .background(
                isSelected ? StudentPalette.selected : StudentPalette.card,
                in: RoundedRectangle(cornerRadius: 6)
            )
            .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    @ViewBuilder
    private var mark: some View {
        if isSelected {
            Circle()
                .fill(StudentPalette.lime)
                .overlay {
                    Image("LearningCheckIcon")
                        .resizable()
                        .frame(width: 14, height: 14)
                }
        } else {
            Circle()
                .strokeBorder(Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255), lineWidth: 1.5)
        }
    }
}
