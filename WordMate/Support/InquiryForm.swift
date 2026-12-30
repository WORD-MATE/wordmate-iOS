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
                    .foregroundStyle(StudentPalette.description)
                    .padding(.horizontal, 20)
                    .frame(height: 48)
                    .contentShape(Rectangle())

                Button("보내기") { }
                    .foregroundStyle(StudentPalette.muted)
                    .padding(.horizontal, 20)
                    .frame(height: 48)
                    .background(StudentPalette.selected, in: RoundedRectangle(cornerRadius: 6))
                    .disabled(true)
            }
            .buttonStyle(.plain)
            .font(.system(size: 15, weight: .bold))
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
