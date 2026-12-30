import SwiftUI

struct StudentSheetTextField: View {
    let label: String
    @Binding var text: String
    var fieldHeight: CGFloat = 50
    var helpText: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255))
                .frame(height: 20)
                .accessibilityHidden(true)

            TextField("", text: $text)
                .font(.system(size: 15, weight: .regular))
                .foregroundStyle(Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255))
                .padding(.horizontal, 15)
                .frame(height: fieldHeight)
                .background(
                    Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255),
                    in: RoundedRectangle(cornerRadius: 6)
                )
                .accessibilityLabel(label)
                .accessibilityHint(helpText ?? "")

            if let helpText {
                Text(helpText)
                    .font(.system(size: 12, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255))
                    .frame(height: 18)
                    .accessibilityHidden(true)
            }
        }
    }
}
