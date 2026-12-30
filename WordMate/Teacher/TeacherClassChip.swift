import SwiftUI

struct TeacherClassChip: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Circle()
                    .strokeBorder(Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255), lineWidth: 1.5)
                    .frame(width: 20, height: 20)

                Text(title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(StudentPalette.description)
                    .lineLimit(1)
                    .fixedSize()
            }
            .padding(.leading, 12)
            .padding(.trailing, 16)
            .frame(height: 44)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
    }
}
