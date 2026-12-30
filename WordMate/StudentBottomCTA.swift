import SwiftUI

struct StudentBottomCTA: View {
    let title: String
    var isEnabled = true
    var height: CGFloat = 49
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 15, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(isEnabled ? StudentPalette.accentInk : StudentPalette.muted)
                .frame(maxWidth: .infinity)
                .frame(height: height)
                .background(
                    isEnabled ? StudentPalette.lime : StudentPalette.selected,
                    in: RoundedRectangle(cornerRadius: 6)
                )
                .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .allowsHitTesting(isEnabled)
        .padding(.horizontal, 20)
        .padding(.top, 13)
        .padding(.bottom, 12)
        .background(Color.white)
    }
}
