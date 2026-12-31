import SwiftUI

struct BattleCodeField: View {
    @Binding var code: String
    @FocusState private var isFocused: Bool

    static let length = 6

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<Self.length, id: \.self) { index in
                cell(at: index)
            }
        }
        .background {
            TextField("참가 코드", text: $code)
                .keyboardType(.asciiCapable)
                .textInputAutocapitalization(.characters)
                .autocorrectionDisabled()
                .focused($isFocused)
                .opacity(0.02)
                .accessibilityLabel("참가 코드 6자리")
        }
        .contentShape(Rectangle())
        .onTapGesture { isFocused = true }
        .onChange(of: code) { _, newValue in
            let filtered = newValue.uppercased().filter { $0.isASCII && ($0.isLetter || $0.isNumber) }
            code = String(filtered.prefix(Self.length))
        }
    }

    private func cell(at index: Int) -> some View {
        let characters = Array(code)

        return Text(index < characters.count ? String(characters[index]) : "")
            .font(.system(size: 28, weight: .heavy))
            .tracking(-0.15)
            .foregroundStyle(StudentPalette.ink)
            .frame(maxWidth: .infinity)
            .frame(height: 64)
            .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 8))
            .overlay {
                if index == characters.count {
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(StudentPalette.ink, lineWidth: 1.5)
                }
            }
            .accessibilityHidden(true)
    }
}
