import SwiftUI

struct BattlePromptCard: View {
    let instruction: String
    let prompt: String

    var body: some View {
        VStack(spacing: 10) {
            Text(instruction)
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 19.5)

            Text(prompt)
                .font(.system(size: 28, weight: .heavy))
                .tracking(-0.84)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 37.8)
        }
        .lineLimit(1)
        .padding(.horizontal, 20)
        .padding(.top, 32)
        .padding(.bottom, 28)
        .frame(maxWidth: .infinity)
        .frame(height: 168)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
