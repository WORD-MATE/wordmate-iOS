import SwiftUI

struct StudentBattleView: View {
    @State private var notice: String?
    @State private var showsRecord = false
    @State private var showsCreate = false
    @State private var showsJoinCode = false
    @State private var showsMatching: Bool

    init(initiallyShowsMatching: Bool = false) {
        _showsMatching = State(initialValue: initiallyShowsMatching)
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "대결", onNotification: { notice = "알림" })

            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    VStack(spacing: 8) {
                        ForEach(BattleMode.allCases) { mode in
                            BattleModeCard(mode: mode) { open(mode) }
                        }
                    }

                    recordCard
                    practiceSection
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "대결")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentBottomSheetOverlay(isPresented: showsMatching) {
            BattleMatchingSheet(onCancel: { showsMatching = false })
        }
        .fullScreenCover(isPresented: $showsRecord) {
            StudentBattleRecordView()
        }
        .fullScreenCover(isPresented: $showsCreate) {
            StudentBattleCreateView()
        }
        .fullScreenCover(isPresented: $showsJoinCode) {
            StudentBattleJoinCodeView()
        }
        .studentNotice($notice)
    }

    private func open(_ mode: BattleMode) {
        switch mode {
        case .quick: showsMatching = true
        case .create: showsCreate = true
        case .join: showsJoinCode = true
        }
    }

    private var recordCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                sectionTitle("내 대결 기록")

                Spacer()

                Button {
                    showsRecord = true
                } label: {
                    HStack(spacing: 2) {
                        Text("전체 기록")
                            .font(.system(size: 13, weight: .semibold))
                            .tracking(-0.15)
                            .foregroundStyle(StudentPalette.muted)

                        Image("BattleRecordChevronIcon")
                            .resizable()
                            .frame(width: 16, height: 16)
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }

            BattleRecordSummary()
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var practiceSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            sectionTitle("혼자 연습하기")
                .padding(.bottom, 6)

            BattlePracticeRow(
                title: "연습 모드",
                summary: "대결 방식으로 혼자 풀기 · XP 없음",
                icon: "BattlePracticeIcon",
                iconFrame: CGRect(x: 1.5, y: 0.228, width: 22.205, height: 22.342)
            ) { notice = "연습 모드" }

            BattlePracticeRow(
                title: "오늘의 챌린지",
                summary: "모두 같은 10문제 · 하루 1회",
                icon: "BattleChallengeIcon",
                iconFrame: CGRect(x: 0, y: 0, width: 24, height: 24)
            ) { notice = "오늘의 챌린지" }
        }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 18, weight: .bold))
            .tracking(-0.36)
            .foregroundStyle(StudentPalette.ink)
            .frame(height: 27)
            .accessibilityAddTraits(.isHeader)
    }
}

#Preview("대결 · 789:20659") {
    StudentBattleView()
}
