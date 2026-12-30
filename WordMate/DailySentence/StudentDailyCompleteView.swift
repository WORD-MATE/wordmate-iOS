import SwiftUI

struct StudentDailyCompleteView: View {
    let onClose: () -> Void
    let onHome: () -> Void
    let onReview: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            StudentPlainHeader(title: "", icon: "QuizQuestionCloseIcon", closeLabel: "닫기", onClose: onClose)

            GeometryReader { geometry in
                ScrollView {
                    VStack(spacing: 32) {
                        DailyCompleteSummary()
                        DailyCompleteActions(onHome: onHome, onReview: onReview)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                    .frame(minHeight: geometry.size.height)
                }
                .scrollIndicators(.hidden)
                .scrollBounceBehavior(.basedOnSize)
            }
        }
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
    }
}

#Preview("완료 · 633:7753") {
    StudentDailyCompleteView(onClose: { }, onHome: { }, onReview: { })
}
