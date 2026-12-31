import SwiftUI

struct SettingsSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 19.5)
                .padding(.horizontal, 4)
                .accessibilityAddTraits(.isHeader)

            content
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
    }
}
