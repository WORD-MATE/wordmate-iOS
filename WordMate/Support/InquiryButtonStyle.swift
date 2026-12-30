import SwiftUI

struct InquiryButtonStyle: ButtonStyle {
    let textColor: Color
    var fillColor: Color = .clear

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 15, weight: .bold))
            .foregroundStyle(textColor)
            .padding(.horizontal, 20)
            .frame(height: 48)
            .background(fillColor, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(RoundedRectangle(cornerRadius: 6))
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}
