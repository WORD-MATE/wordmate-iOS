import SwiftUI

struct InquiryCategoryMenu: View {
    let selection: String?
    let onSelect: (String) -> Void

    private var highlighted: String? { selection ?? InquiryDraft.categories.first }

    var body: some View {
        VStack(spacing: 0) {
            ForEach(InquiryDraft.categories, id: \.self) { category in
                row(category)
            }
        }
        .padding(7)
    }

    private func row(_ category: String) -> some View {
        let isHighlighted = category == highlighted

        return Button { onSelect(category) } label: {
            Text(category)
                .font(.system(size: 15, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(isHighlighted ? StudentPalette.ink : StudentPalette.description)
                .padding(.horizontal, 10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: 44)
                .background(
                    isHighlighted ? StudentPalette.ink.opacity(0.04) : .clear,
                    in: RoundedRectangle(cornerRadius: 4)
                )
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(category == selection ? .isSelected : [])
    }
}
