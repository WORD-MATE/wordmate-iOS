import SwiftUI

struct DailyActionButton: View {
    let title: String
    var isAccent = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(isAccent ? StudentPalette.accentInk : StudentPalette.ink)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(
                    isAccent ? StudentPalette.lime : StudentPalette.control,
                    in: RoundedRectangle(cornerRadius: 6)
                )
                .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
    }
}
