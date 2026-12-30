import SwiftUI

struct StudentBattleCreateView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?
    @State private var selectedPack = BattlePack.samples[0]

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "대결방 만들기", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                BattlePackSelection(
                    packs: Array(BattlePack.samples.prefix(4)),
                    totalCount: BattlePack.samples.count,
                    selected: $selectedPack,
                    onBrowse: { notice = "다른 단어팩 고르기" }
                )
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .scrollIndicators(.hidden)

            StudentBottomCTA(title: "다음", height: 48) { notice = "대결 설정" }

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "대결")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }
}

#Preview("만들기 · 789:20759") {
    StudentBattleCreateView()
}
