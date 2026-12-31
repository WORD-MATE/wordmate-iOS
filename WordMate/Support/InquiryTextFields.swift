import SwiftUI

struct InquiryTextFields: View {
    @Binding var draft: InquiryDraft
    @FocusState private var isBodyFocused: Bool

    private let bodyPrompt = "언제, 어느 화면에서, 어떤 기기로 썼는지 적어 주면 더 빨리 도와드릴 수 있어요"

    var body: some View {
        InquiryField(label: "제목") {
            TextField("제목", text: $draft.title, prompt: titlePrompt)
                .font(.system(size: 15, weight: .regular))
                .foregroundStyle(StudentPalette.ink)
                .padding(.horizontal, 15)
                .frame(height: 50)
                .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
        }

        InquiryField(label: "내용") {
            ZStack(alignment: .topLeading) {
                if draft.body.isEmpty {
                    Text(bodyPrompt)
                        .foregroundStyle(StudentPalette.muted)
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityHidden(true)
                }

                TextField("", text: $draft.body, axis: .vertical)
                    .lineLimit(1...5)
                    .foregroundStyle(StudentPalette.ink)
                    .focused($isBodyFocused)
                    .accessibilityLabel("내용")
                    .accessibilityHint(bodyPrompt)
            }
            .font(.system(size: 15, weight: .regular))
            .lineSpacing(4.6)
            .padding(.horizontal, 15)
            .padding(.vertical, 17)
            .frame(maxWidth: .infinity, minHeight: 160, maxHeight: 160, alignment: .topLeading)
            .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(Rectangle())
            .onTapGesture { isBodyFocused = true }

            Text("\(draft.body.count) / \(String(InquiryDraft.maximumBodyLength)) · \(InquiryDraft.minimumBodyLength)자 이상")
                .font(.system(size: 12, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 18)
        }
    }

    private var titlePrompt: Text {
        Text("어떤 문제인지 짧게 적어 주세요").foregroundStyle(StudentPalette.muted)
    }
}
