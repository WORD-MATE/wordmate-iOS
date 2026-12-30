import SwiftUI

struct FAQList: View {
    let items: [FAQItem]
    let onSelect: (FAQItem) -> Void

    var body: some View {
        VStack(spacing: 0) {
            ForEach(items) { item in
                Button { onSelect(item) } label: { row(item) }
                    .buttonStyle(.plain)
                    .overlay(alignment: .top) {
                        if item.id != items.first?.id {
                            StudentPalette.border
                                .frame(height: 1)
                                .padding(.horizontal, 14)
                        }
                    }
            }
        }
        .padding(5)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func row(_ item: FAQItem) -> some View {
        HStack(spacing: 12) {
            Text("Q")
                .font(.system(size: 15, weight: .heavy))
                .foregroundStyle(StudentPalette.muted)
                .accessibilityHidden(true)

            Text(item.question)
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
                .frame(maxWidth: .infinity, alignment: .leading)

            Image("SupportExpandIcon").accessibilityHidden(true)
        }
        .tracking(-0.15)
        .lineLimit(1)
        .padding(.horizontal, 14)
        .frame(height: 54.5)
        .contentShape(Rectangle())
    }
}
