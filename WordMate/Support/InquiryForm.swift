import SwiftUI

struct InquiryForm: View {
    @Binding var draft: InquiryDraft
    @State private var showsCategories: Bool
    let onSend: () -> Void
    let onCancel: () -> Void

    init(
        draft: Binding<InquiryDraft>,
        showsCategories: Bool = false,
        onSend: @escaping () -> Void,
        onCancel: @escaping () -> Void
    ) {
        _draft = draft
        _showsCategories = State(initialValue: showsCategories)
        self.onSend = onSend
        self.onCancel = onCancel
    }

    var body: some View {
        VStack(spacing: 14) {
            InquiryCategoryField(category: draft.category, isOpen: showsCategories) {
                showsCategories.toggle()
            }
            .overlay(alignment: .top) {
                if showsCategories {
                    InquiryCategoryMenu(selection: draft.category) { category in
                        draft.category = category
                        showsCategories = false
                    }
                    .offset(y: 84)
                }
            }
            .zIndex(1)

            InquiryTextFields(draft: $draft)

            HStack(spacing: 8) {
                Button("취소", action: onCancel)
                    .buttonStyle(InquiryButtonStyle(textColor: StudentPalette.description))

                InquirySendButton(isEnabled: draft.canSend, action: onSend)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
