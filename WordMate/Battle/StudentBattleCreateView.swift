import SwiftUI

struct StudentBattleCreateView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?
    @State private var selectedPack = BattlePack.samples[0]
    @State private var settings = BattleSettings()
    @State private var showsSettings: Bool
    @State private var showsPackPicker: Bool
    @State private var showsLobby = false

    private var visiblePacks: [BattlePack] {
        let packs = Array(BattlePack.samples.prefix(4))
        return packs.contains(selectedPack) ? packs : packs.dropLast() + [selectedPack]
    }

    init(initiallyShowsSettings: Bool = false, initiallyShowsPackPicker: Bool = false) {
        _showsPackPicker = State(initialValue: initiallyShowsPackPicker)
        _showsSettings = State(initialValue: initiallyShowsSettings)
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "대결방 만들기", onBack: goBack, onNotification: { notice = "알림" })

            ScrollView {
                Group {
                    if showsSettings {
                        BattleSettingsForm(pack: selectedPack, settings: $settings)
                    } else {
                        BattlePackSelection(
                            packs: visiblePacks,
                            totalCount: BattlePack.samples.count,
                            selected: $selectedPack,
                            onBrowse: { showsPackPicker = true }
                        )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .scrollIndicators(.hidden)

            StudentBottomCTA(title: showsSettings ? "방 만들기" : "다음", height: 48, action: goNext)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "대결")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentBottomSheetOverlay(isPresented: showsPackPicker) {
            BattlePackPickerSheet(selected: selectedPack) { pack in
                selectedPack = pack
                showsPackPicker = false
            }
        }
        .fullScreenCover(isPresented: $showsLobby) {
            StudentBattleLobbyView()
        }
        .studentNotice($notice)
    }

    private func goBack() {
        if showsSettings {
            showsSettings = false
        } else {
            dismiss()
        }
    }

    private func goNext() {
        if showsSettings {
            showsLobby = true
        } else {
            showsSettings = true
        }
    }
}

#Preview("만들기 · 789:20759") {
    StudentBattleCreateView()
}

#Preview("대결 설정 · 789:20845") {
    StudentBattleCreateView(initiallyShowsSettings: true)
}
