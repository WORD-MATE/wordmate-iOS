import SwiftUI

struct FAQSection: View {
    @State private var category = "전체"

    let onSelect: (FAQItem) -> Void
    let onInquiry: () -> Void

    private var items: [FAQItem] {
        category == "전체" ? FAQItem.samples : FAQItem.samples.filter { $0.category == category }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            StudentFilterChips(options: FAQItem.categories, selection: $category)

            FAQList(items: items, onSelect: onSelect)

            HStack(spacing: 8) {
                Text("찾는 답이 없나요?")
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(StudentPalette.description)

                Button(action: onInquiry) {
                    HStack(spacing: 2) {
                        Text("1:1 문의하기")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(StudentPalette.ink)
                        Image("DailyNextIcon").accessibilityHidden(true)
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
            .tracking(-0.15)
            .frame(height: 21)
        }
    }
}
