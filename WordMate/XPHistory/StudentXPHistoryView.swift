import SwiftUI

struct StudentXPHistoryView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var filter = "전체"
    @State private var notice: String?

    private var days: [XPDay] {
        guard filter != "전체" else { return XPDay.samples }

        return XPDay.samples.compactMap { day in
            let entries = day.entries.filter { $0.category.rawValue == filter }
            return entries.isEmpty ? nil : XPDay(title: day.title, entries: entries)
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "XP 적립 내역", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    XPSummaryCard()

                    StudentSegmentedTabs(options: ["전체", "학습", "대결", "오늘의 문장", "미션"], selection: $filter)

                    ForEach(days) { day in
                        XPDaySection(day: day)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "마이")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }
}

#Preview("XP 적립 내역 · 635:9546") {
    StudentXPHistoryView()
}
