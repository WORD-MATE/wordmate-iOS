import SwiftUI

struct TermsHeader: View {
    let title: String
    let version: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 24, weight: .heavy))
                .tracking(-0.72)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 36)
                .accessibilityAddTraits(.isHeader)

            Text(version)
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 22.5)
        }
        .padding(.bottom, 21)
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay(alignment: .bottom) {
            StudentPalette.border.frame(height: 1)
        }
    }
}
