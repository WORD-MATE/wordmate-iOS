import SwiftUI

struct FriendProfileButton: View {
    let title: String
    var icon: String?
    var isPlain = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon {
                    Image(icon).accessibilityHidden(true)
                }

                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(isPlain ? StudentPalette.description : StudentPalette.ink)
            }
            .lineLimit(1)
            .padding(.horizontal, 20)
            .frame(height: 48)
            .background(
                isPlain ? Color.clear : StudentPalette.control,
                in: RoundedRectangle(cornerRadius: 6)
            )
            .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
    }
}
