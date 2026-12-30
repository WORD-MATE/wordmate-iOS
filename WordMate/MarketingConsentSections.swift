import SwiftUI

struct MarketingConsentSections: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            ForEach(MarketingConsentSection.all) { section in
                VStack(alignment: .leading, spacing: 6) {
                    Text(section.title)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)
                        .frame(height: 22.5)
                        .accessibilityAddTraits(.isHeader)

                    Text(section.text)
                        .font(.system(size: 14, weight: .regular))
                        .lineSpacing(7.1)
                        .foregroundStyle(StudentPalette.description)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.vertical, 3.5)
                }
            }
        }
        .tracking(-0.15)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
