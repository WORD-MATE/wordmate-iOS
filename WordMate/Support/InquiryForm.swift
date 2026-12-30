import SwiftUI

struct InquiryForm: View {
    @Binding var draft: InquiryDraft
    let onSelectCategory: () -> Void
    let onCancel: () -> Void

    var body: some View {
        VStack(spacing: 14) {
            InquiryCategoryField(category: draft.category, action: onSelectCategory)

            InquiryTextFields(draft: $draft)

            HStack(spacing: 8) {
                Button("취소", action: onCancel)
                    .buttonStyle(InquiryButtonStyle(textColor: StudentPalette.description))

                Button("보내기") { }
                    .buttonStyle(InquiryButtonStyle(textColor: StudentPalette.muted, fillColor: StudentPalette.selected))
                    .disabled(true)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
