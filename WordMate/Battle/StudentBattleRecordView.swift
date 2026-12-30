import SwiftUI

struct StudentBattleRecordView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "대결 기록", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Text("내 대결 기록")
                        .font(.system(size: 18, weight: .bold))
                        .tracking(-0.36)
                        .foregroundStyle(StudentPalette.ink)
                        .frame(height: 27)
                        .accessibilityAddTraits(.isHeader)

                    BattleRecordSummary()
                        .padding(.top, 14)

                    ForEach(BattleRecord.samples) { record in
                        BattleRecordRow(record: record) { notice = record.title }
                    }
                }
                .padding(21)
                .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
                .padding(.horizontal, 20)
                .padding(.vertical, 32)
            }
            .scrollIndicators(.hidden)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "대결")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }
}

#Preview("대결 기록 · 789:20839") {
    StudentBattleRecordView()
}
