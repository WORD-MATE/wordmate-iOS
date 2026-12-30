import SwiftUI

struct StudentDailySentenceView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var wordIndex: Int
    @State private var notice: String?
    @State private var showsQuiz = false

    private let words = DailyWord.samples

    init(initialWordIndex: Int = 0) {
        _wordIndex = State(initialValue: initialWordIndex)
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "오늘의 문장", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 0) {
                    DailySentenceCard { notice = "문장 듣기" }

                    DailyWordSection(
                        words: words,
                        index: $wordIndex,
                        onNotice: { notice = $0 },
                        onStartQuiz: { showsQuiz = true }
                    )
                    .padding(.top, 32)

                    DailyQuizCard(
                        onStart: { showsQuiz = true },
                        onSave: { notice = "핵심 어휘 저장" }
                    )
                    .padding(.top, 24)

                    PastSentenceList { notice = "\($0) 문장" }
                        .padding(.top, 32)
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
        .studentNotice($notice)
        .fullScreenCover(isPresented: $showsQuiz) {
            StudentDailyQuizView(onHome: { dismiss() })
        }
    }
}

#Preview("오늘의 문장 · 633:7367") {
    StudentDailySentenceView()
}

#Preview("마지막 어휘 · 633:7523") {
    StudentDailySentenceView(initialWordIndex: 2)
}
