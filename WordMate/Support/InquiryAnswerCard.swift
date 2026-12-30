import SwiftUI

struct InquiryAnswerCard: View {
    let answer: Inquiry.Answer

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image("SupportReplyLogo")
                .frame(width: 32, height: 32)
                .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 4))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 8) {
                    Text("WORD MATE 답변")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)
                    Text(answer.date)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(StudentPalette.muted)
                }
                .lineLimit(1)
                .frame(height: 19.5)

                Text(answer.text)
                    .font(.system(size: 14, weight: .regular))
                    .lineSpacing(7.1)
                    .foregroundStyle(StudentPalette.ink)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.vertical, 3.5)
            }
            .tracking(-0.15)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(16)
        .background(Color.white, in: RoundedRectangle(cornerRadius: 6))
        .accessibilityElement(children: .combine)
    }
}
