import SwiftUI

struct StudentSelectionMark: View {
    let isSelected: Bool

    var body: some View {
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
