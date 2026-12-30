import SwiftUI

struct StudentBattleJoinCodeView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var code: String
    @State private var notice: String?

    init(initialCode: String = "") {
        _code = State(initialValue: initialCode)
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "코드로 참가", onBack: { dismiss() })

            VStack(alignment: .leading, spacing: 32) {
                BattleJoinCodeHeading()
                BattleCodeField(code: $code)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.horizontal, 20)
            .padding(.top, 24)

            StudentBottomCTA(title: "참가하기", isEnabled: code.count == BattleCodeField.length) {
                notice = "참가하기"
            }
        }
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }
}

#Preview("코드 입력 · 789:20821") {
    StudentBattleJoinCodeView(initialCode: "0903")
}
