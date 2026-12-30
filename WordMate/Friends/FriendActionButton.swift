import SwiftUI

struct FriendActionButton: View {
    let title: String
    var icon: String?
    var isAccent = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon {
                    Image(icon).accessibilityHidden(true)
                }

                Text(title)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(isAccent ? StudentPalette.accentInk : StudentPalette.ink)
            }
            .lineLimit(1)
            .fixedSize()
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
