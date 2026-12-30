import SwiftUI

struct StudentSolvedWordsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?

    private let words = SolvedWord.samples

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(
                title: "수능 필수 영단어 Day 12",
                onBack: { dismiss() },
                onNotification: { notice = "알림" }
            )

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("4지선다 · 영→한 · 11월 8일 16:40")
                        .font(.system(size: 14, weight: .regular))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.description)
                        .lineLimit(1)
                        .frame(height: 21)

                    SolvedWordList(words: words)
                }
                .padding(.horizontal, 20)
                .padding(.top, 4)
                .padding(.bottom, 24)
            }
            .scrollIndicators(.hidden)

            SolvedRetryBar(wrongCount: words.count { !$0.isCorrect }) { notice = $0 }
            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }
}

#Preview("최근 풀이 기록 · 632:6053") {
    StudentSolvedWordsView()
}
