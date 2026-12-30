import SwiftUI

struct ConsentMark: View {
    let isSelected: Bool
    let color: Color

    var body: some View {
        ZStack {
            if isSelected {
                Circle().fill(color)
                Image("LearningCheckIcon")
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
