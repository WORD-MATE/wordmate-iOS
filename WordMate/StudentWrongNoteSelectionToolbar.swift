import SwiftUI

struct StudentWrongNoteSelectionToolbar: View {
    let selectedCount: Int
    let onGraduate: () -> Void
    let onDelete: () -> Void

    var body: some View {
        HStack(spacing: 6) {
            Text("\(selectedCount)개 선택")
                .font(.system(size: 14, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(Self.ink)
                .fixedSize()
                .padding(.trailing, 6)
                .accessibilityIdentifier("wrong-note-selected-count")

            Button(action: onGraduate) {
                label("졸업", color: Self.ink, fill: Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255)) {
                    Image("WrongNoteGraduateIcon")
                        .resizable()
                        .frame(width: 15.395, height: 13.592)
                }
            }
            .accessibilityHint("선택한 단어를 졸업 목록으로 옮깁니다.")

            Button(action: onDelete) {
                label("삭제", color: .white, fill: Color(red: 193 / 255, green: 61 / 255, blue: 44 / 255)) {
                    Image("WrongNoteDeleteIcon")
                        .resizable()
                        .frame(width: 16, height: 16)
                }
            }
            .accessibilityHint("선택한 단어를 오답노트에서 삭제합니다.")
        }
        .buttonStyle(.plain)
        .padding(.leading, 16)
        .padding(.trailing, 8)
        .frame(height: 54)
        .background {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(red: 230 / 255, green: 232 / 255, blue: 235 / 255))
                .shadow(color: .black.opacity(0.35), radius: 16, x: 0, y: 12)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .strokeBorder(Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255), lineWidth: 1)
        }
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("wrong-note-selection-toolbar")
    }

    private func label<Icon: View>(
        _ title: String,
        color: Color,
        fill: Color,
        @ViewBuilder icon: () -> Icon
    ) -> some View {
        HStack(spacing: 8) {
            icon()
                .frame(width: 16, height: 16)
                .accessibilityHidden(true)
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(color)
                .fixedSize()
        }
        .padding(.horizontal, 14)
        .frame(height: 36)
        .background(fill, in: RoundedRectangle(cornerRadius: 4))
        .contentShape(RoundedRectangle(cornerRadius: 4))
    }

    private static let ink = Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
}

#Preview("선택 툴바") {
    StudentWrongNoteSelectionToolbar(selectedCount: 1, onGraduate: { }, onDelete: { })
}
