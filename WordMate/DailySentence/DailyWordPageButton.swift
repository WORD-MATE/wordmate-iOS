import SwiftUI

struct DailyWordPageButton: View {
    let title: String
    var leadingIcon: String?
    var trailingIcon: String?
    var isAccent = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let leadingIcon {
                    Image(leadingIcon).accessibilityHidden(true)
                }

                Text(title)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(isAccent ? StudentPalette.accentInk : StudentPalette.ink)

                if let trailingIcon {
                    Image(trailingIcon).accessibilityHidden(true)
                }
            }
            .lineLimit(1)
            .padding(.horizontal, 14)
            .frame(height: 36)
            .background(
                isAccent ? StudentPalette.lime : StudentPalette.control,
                in: RoundedRectangle(cornerRadius: 4)
            )
            .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
    }
}
