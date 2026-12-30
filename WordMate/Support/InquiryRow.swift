import SwiftUI

struct InquiryRow: View {
    let inquiry: Inquiry
    let isExpanded: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 6) {
                        StudentTag(title: inquiry.category)
                        StudentTag(
                            title: inquiry.answer == nil ? "답변 대기" : "답변 완료",
                            isAccent: inquiry.answer != nil
                        )
                    }

                    Text(inquiry.title)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)
                        .frame(height: 22.5)

                    Text(inquiry.date)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(StudentPalette.muted)
                        .frame(height: 18)
                }
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)

                Image("SupportExpandIcon")
                    .rotationEffect(.degrees(isExpanded ? 180 : 0))
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 16)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityValue(isExpanded ? "펼쳐짐" : "접힘")
    }
}
