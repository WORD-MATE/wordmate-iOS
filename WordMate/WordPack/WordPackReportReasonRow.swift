import SwiftUI

struct WordPackReportReasonRow: View {
    let reason: WordPackReportReason
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 12) {
                selectionMark

                Text(reason.title)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255))
                    .lineLimit(1)

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 14)
            .frame(height: 46)
            .background(rowBackground, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var rowBackground: Color {
        isSelected
            ? Color(red: 230 / 255, green: 232 / 255, blue: 235 / 255)
            : Color(red: 248 / 255, green: 249 / 255, blue: 250 / 255)
    }

    private var selectionMark: some View {
        ZStack {
            if isSelected {
                Circle()
                    .fill(Color(red: 182 / 255, green: 224 / 255, blue: 42 / 255))
                Image("WrongNoteCheckIcon")
                    .resizable()
                    .frame(width: 14, height: 14)
            } else {
                Circle()
                    .strokeBorder(Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255), lineWidth: 1.5)
            }
        }
        .frame(width: 22, height: 22)
        .accessibilityHidden(true)
    }
}
