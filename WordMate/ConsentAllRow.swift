import SwiftUI

struct ConsentAllRow: View {
    @ScaledMetric(relativeTo: .body) private var textSize = 16.0

    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                ConsentMark(isSelected: isSelected, color: StudentPalette.lime)
                Text("전체 동의하기")
                    .font(.system(size: textSize, weight: .heavy))
                    .foregroundStyle(StudentPalette.ink)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(
                isSelected ? StudentPalette.selected : StudentPalette.card,
                in: RoundedRectangle(cornerRadius: 8)
            )
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("전체 동의하기")
        .accessibilityValue(isSelected ? "선택됨" : "선택 안 됨")
    }
}

#Preview("전체 동의 행") {
    VStack {
        ConsentAllRow(isSelected: false) { }
        ConsentAllRow(isSelected: true) { }
    }
    .padding()
}
