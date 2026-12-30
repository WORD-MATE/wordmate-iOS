import SwiftUI

struct StudentBattleResultView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?
    @State private var showsWrongWords = false
    @State private var reportedPlayer: BattleResultPlayer?
    private let initialReportReason: BattleReportReason?

    private let players = BattleResultPlayer.samples

    init(initiallyReportedRank: Int? = nil, initialReportReason: BattleReportReason? = nil) {
        self.initialReportReason = initialReportReason
        _reportedPlayer = State(initialValue: BattleResultPlayer.samples.first { $0.rank == initiallyReportedRank })
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentPlainHeader(
                title: "대결 결과",
                icon: "QuizQuestionCloseIcon",
                closeLabel: "닫기",
                onClose: { dismiss() }
            )

            ScrollView {
                VStack(alignment: .leading, spacing: 36) {
                    summary
                    ranking
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            BattleWrongWordsLink(count: 1) { showsWrongWords = true }
        }
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentBottomSheetOverlay(isPresented: reportedPlayer != nil) {
            StudentReportSheet(
                title: "\(reportedPlayer?.name ?? "")님을 신고할까요?",
                reasons: BattleReportReason.allCases.map(\.title),
                initialReason: initialReportReason?.title,
                onSubmit: {
                    reportedPlayer = nil
                    notice = "신고하기"
                },
                onCancel: { reportedPlayer = nil }
            )
        }
        .fullScreenCover(isPresented: $showsWrongWords) {
            StudentBattleWrongWordsView()
        }
        .studentNotice($notice)
    }

    private var summary: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("1위! 축하해요")
                .font(.system(size: 28, weight: .heavy))
                .tracking(-0.98)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 42)
                .accessibilityAddTraits(.isHeader)

            BattlePodium(players: players)
                .padding(.top, 16)
                .padding(.bottom, 8)

            BattleResultStats()
                .padding(.top, 8)

            shareButton
                .padding(.top, 4)
        }
    }

    private var shareButton: some View {
        Button {
            notice = "결과 공유하기"
        } label: {
            HStack(spacing: 8) {
                Image("BattleShareIcon")
                    .resizable()
                    .frame(width: 14.235, height: 14.849)
                    .frame(width: 18, height: 18)
                    .accessibilityHidden(true)

                Text("결과 공유하기")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(StudentPalette.description)
            }
            .padding(.horizontal, 20)
            .frame(height: 48)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
    }

    private var ranking: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("전체 순위")
                .font(.system(size: 16, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 24)
                .accessibilityAddTraits(.isHeader)

            VStack(spacing: 0) {
                ForEach(players) { player in
                    BattleResultRow(player: player) { reportedPlayer = player }
                }
            }
        }
    }
}

#Preview("결과 · 789:20786") {
    StudentBattleResultView()
}
