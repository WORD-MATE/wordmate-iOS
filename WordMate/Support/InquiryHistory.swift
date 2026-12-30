import SwiftUI

struct InquiryHistory: View {
    @State private var expandedID: String? = Inquiry.samples.first?.id

    let inquiries: [Inquiry]
    let onWrite: () -> Void
    let onSelectWithoutBody: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                Text("보통 1~2일 안에 답변해요. 답변은 문의 내역에서 확인할 수 있어요.")
                    .font(.system(size: 14, weight: .regular))
                    .tracking(-0.15)
                    .lineSpacing(4.3)
                    .foregroundStyle(StudentPalette.description)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, minHeight: 42, alignment: .leading)

                FriendActionButton(title: "문의 작성", icon: "SupportWriteIcon", isAccent: true, action: onWrite)
            }

            VStack(spacing: 0) {
                ForEach(inquiries) { inquiry in
                    item(inquiry)
                }
            }
            .padding(5)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
    }

    private func item(_ inquiry: Inquiry) -> some View {
        let isExpanded = expandedID == inquiry.id

        return VStack(spacing: 0) {
            InquiryRow(inquiry: inquiry, isExpanded: isExpanded) {
                if inquiry.body == nil {
                    onSelectWithoutBody()
                } else {
                    expandedID = isExpanded ? nil : inquiry.id
                }
            }

            if isExpanded, let text = inquiry.body {
                VStack(alignment: .leading, spacing: 12) {
                    Text(text)
                        .font(.system(size: 14, weight: .regular))
                        .tracking(-0.15)
                        .lineSpacing(7.1)
                        .foregroundStyle(StudentPalette.description)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.vertical, 3.5)

                    if let answer = inquiry.answer {
                        InquiryAnswerCard(answer: answer)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 14)
                .padding(.bottom, 18)
            }
        }
        .overlay(alignment: .top) {
            if inquiry.id != inquiries.first?.id {
                StudentPalette.border
                    .frame(height: 1)
                    .padding(.horizontal, 14)
            }
        }
    }
}
