import SwiftUI

struct DailyQuizPrompt: View {
    let kind: String
    let prompt: String

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            StudentTag(title: kind, isAccent: true)

            Text(prompt)
                .font(.system(size: 22, weight: .heavy))
                .tracking(-0.66)
                .lineSpacing(3.4)
                .foregroundStyle(StudentPalette.ink)
                .fixedSize(horizontal: false, vertical: true)
                .frame(minHeight: 29.7)
                .accessibilityAddTraits(.isHeader)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
