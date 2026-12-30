import SwiftUI

struct TeacherValue: View {
    let value: Int
    let unit: String
    let valueSize: CGFloat
    let unitSize: CGFloat
    var color = StudentPalette.ink

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 3) {
            Text(String(value))
                .font(.system(size: valueSize, weight: .heavy))
                .foregroundStyle(color)
            Text(unit)
                .font(.system(size: unitSize, weight: .semibold))
                .foregroundStyle(StudentPalette.description)
        }
        .tracking(-valueSize * 0.03)
        .lineLimit(1)
        .fixedSize()
    }
}
