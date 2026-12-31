import SwiftUI

struct InquiryCategoryField: View {
    let category: String?
    var isOpen = false
    let action: () -> Void

    var body: some View {
        InquiryField(label: "문의 유형") {
            Button(action: action) {
                HStack {
                    Text(category ?? "선택해 주세요")
                        .font(.system(size: 15, weight: .regular))
                        .foregroundStyle(category == nil ? StudentPalette.muted : StudentPalette.ink)

                    Spacer(minLength: 8)

                    Image("WrongNoteDropdownIcon")
                        .rotationEffect(.degrees(isOpen ? 180 : 0))
                        .accessibilityHidden(true)
                }
                .padding(.horizontal, 15)
                .frame(height: 50)
                .background(
                    isOpen ? StudentPalette.selected : StudentPalette.control,
                    in: RoundedRectangle(cornerRadius: 6)
                )
                .contentShape(RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
            .accessibilityLabel("문의 유형")
            .accessibilityValue(category ?? "선택 안 됨")
        }
    }
}
