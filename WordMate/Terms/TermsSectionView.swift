import SwiftUI

struct TermsSectionView: View {
    let section: TermsArticle.Section

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(section.title)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 24)
                .accessibilityAddTraits(.isHeader)

            Text(section.text)
                .font(.system(size: 15, weight: .regular))
                .lineSpacing(9.1)
                .foregroundStyle(StudentPalette.description)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.vertical, 4.5)
        }
        .tracking(-0.15)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
