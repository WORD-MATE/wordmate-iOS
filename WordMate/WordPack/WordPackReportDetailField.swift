import SwiftUI

struct WordPackReportDetailField: View {
    @Binding var text: String

    var body: some View {
        TextField(
            "",
            text: $text,
            prompt: Text("자세한 내용 (선택)")
                .foregroundStyle(Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255)),
            axis: .vertical
        )
        .font(.system(size: 15, weight: .regular))
        .foregroundStyle(Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255))
        .lineLimit(1...3)
        .padding(.horizontal, 15)
        .padding(.vertical, 18.5)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .frame(height: 106.5, alignment: .topLeading)
        .background(Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255), in: RoundedRectangle(cornerRadius: 6))
        .accessibilityLabel("자세한 내용, 선택 사항")
        .accessibilityIdentifier("wordpack-report-detail")
    }
}
