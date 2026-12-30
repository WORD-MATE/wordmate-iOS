import SwiftUI

struct BattleReactionBar: View {
    let onSend: (String) -> Void

    private let reactions = ["👍", "🔥", "👏", "😂", "😮", "😢"]

    var body: some View {
        HStack(spacing: 4) {
            ForEach(reactions, id: \.self) { reaction in
                Button {
                    onSend(reaction)
                } label: {
                    Text(reaction)
                        .font(.system(size: 22))
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("리액션 \(reaction)")
            }
        }
    }
}
