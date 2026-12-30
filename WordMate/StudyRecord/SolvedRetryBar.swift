import SwiftUI

struct SolvedRetryBar: View {
    let wrongCount: Int
    let onRetry: (String) -> Void

    var body: some View {
        HStack(spacing: 8) {
            button("틀린 \(wrongCount)개 다시 풀기", isPrimary: true)
            button("같은 설정으로 다시 풀기", isPrimary: false)
        }
        .padding(.horizontal, 20)
        .padding(.top, 13)
        .padding(.bottom, 12)
        .background(.white)
    }

    private func button(_ title: String, isPrimary: Bool) -> some View {
        Button {
            onRetry(title)
        } label: {
            Text(title)
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(isPrimary ? StudentPalette.accentInk : StudentPalette.ink)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .padding(.horizontal, 8)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(
                    isPrimary ? StudentPalette.lime : StudentPalette.control,
                    in: RoundedRectangle(cornerRadius: 6)
                )
                .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
    }
}
