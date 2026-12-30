import SwiftUI

struct TeacherClassSaveButton: View {
    let count: Int
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(count > 0 ? "\(count)개 반 저장" : "반을 선택해 주세요")
        }
        .buttonStyle(TeacherSaveButtonStyle(isActive: count > 0))
        .disabled(count == 0)
    }
}

private struct TeacherSaveButtonStyle: ButtonStyle {
    let isActive: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .bold))
            .foregroundStyle(isActive ? StudentPalette.accentInk : StudentPalette.muted)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                isActive ? StudentPalette.lime : StudentPalette.selected,
                in: RoundedRectangle(cornerRadius: 6)
            )
            .contentShape(RoundedRectangle(cornerRadius: 6))
    }
}
