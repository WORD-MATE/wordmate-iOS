import SwiftUI

extension View {
    func studentSheetSurface() -> some View {
        padding(.horizontal, 20)
            .padding(.top, 24)
            .padding(.bottom, 20)
            .frame(maxWidth: 480)
            .background(
                Color.white,
                in: UnevenRoundedRectangle(cornerRadii: RectangleCornerRadii(topLeading: 8, topTrailing: 8))
            )
            .accessibilityElement(children: .contain)
            .accessibilityAddTraits(.isModal)
    }
}

struct StudentSheetTitle: View {
    let title: String

    init(_ title: String) {
        self.title = title
    }

    var body: some View {
        Text(title)
            .font(.system(size: 19, weight: .heavy))
            .tracking(-0.15)
            .foregroundStyle(Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255))
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            .frame(height: 28.5)
            .accessibilityAddTraits(.isHeader)
    }
}
