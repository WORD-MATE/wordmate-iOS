import SwiftUI

struct StudentStudyRecordView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var showsSolvedWords = false
    @State private var notice: String?

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "학습 기록", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 32) {
                    StudyRecordSummary()
                    WeeklyStudyChart()
                    StudyStreakCalendar { notice = $0 }
                    recentRecords
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .fullScreenCover(isPresented: $showsSolvedWords) {
            StudentSolvedWordsView()
        }
        .studentNotice($notice)
    }

    private var recentRecords: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("최근 풀이 기록")
                .font(.system(size: 18, weight: .bold))
                .tracking(-0.36)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 27)
                .padding(.bottom, 2)
                .accessibilityAddTraits(.isHeader)

            ForEach(StudyRecord.samples) { record in
                StudyRecordCard(record: record) {
                    if record.id == 0 {
                        showsSolvedWords = true
                    } else {
                        notice = record.title
                    }
                }
            }
        }
    }
}

#Preview("학습 기록 · 787:18790") {
    StudentStudyRecordView()
}
