import SwiftUI

struct DailyQuizWrongFeedback: View {
    let explanation: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("오답이에요")
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(StudentPalette.destructive)
                .frame(height: 21)

            Text(explanation)
                .font(.system(size: 14, weight: .regular))
                .lineSpacing(4.3)
                .foregroundStyle(StudentPalette.ink)
                .fixedSize(horizontal: false, vertical: true)
                .frame(minHeight: 21)
        }
        .tracking(-0.15)
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color(red: 255 / 255, green: 138 / 255, blue: 122 / 255).opacity(0.18),
            in: RoundedRectangle(cornerRadius: 6)
        )
        .accessibilityElement(children: .combine)
    }
}
