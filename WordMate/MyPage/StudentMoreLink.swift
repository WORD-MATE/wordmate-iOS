import SwiftUI

struct StudentMoreLink: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 2) {
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.muted)

                Image("BattleRecordChevronIcon")
                    .resizable()
                    .frame(width: 16, height: 16)
                    .accessibilityHidden(true)
            }
            .frame(height: 19.5)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
