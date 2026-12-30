import SwiftUI

/// 문의 작성 입력란의 제목과 간격을 맞춥니다.
struct InquiryField<Content: View>: View {
    let label: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)
                .accessibilityHidden(true)

            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
