import SwiftUI

struct BattlePackSearchField: View {
    @Binding var text: String
    var placeholder = "단어팩 이름으로 검색"

    var body: some View {
        HStack(spacing: 11) {
            Image("BattlePackSearchIcon")
                .resizable()
                .frame(width: 15.14, height: 15.134)
                .frame(width: 18, height: 18)
                .accessibilityHidden(true)

            TextField(
                placeholder,
                text: $text,
                prompt: Text(placeholder).foregroundStyle(StudentPalette.muted)
            )
            .font(.system(size: 15, weight: .regular))
            .foregroundStyle(StudentPalette.ink)
            .autocorrectionDisabled()
        }
        .padding(.horizontal, 14)
        .frame(height: 50)
        .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
    }
}
