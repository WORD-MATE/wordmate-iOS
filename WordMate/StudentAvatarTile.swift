import SwiftUI

struct StudentAvatarTile: View {
    let size: CGFloat
    let iconSize: CGFloat

    var body: some View {
        Image("BattlePersonIcon")
            .resizable()
            .frame(width: iconSize, height: iconSize)
            .frame(width: size, height: size)
            .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
            .accessibilityHidden(true)
    }
}
