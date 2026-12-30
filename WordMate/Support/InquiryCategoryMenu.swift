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
        .background(Color.white, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .strokeBorder(Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255), lineWidth: 1)
                .allowsHitTesting(false)
        }
        .compositingGroup()
        .shadow(color: .black.opacity(0.35), radius: 20, y: 16)
        .accessibilityElement(children: .contain)
        .accessibilityLabel("문의 유형 목록")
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
