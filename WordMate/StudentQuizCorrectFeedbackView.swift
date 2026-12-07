import SwiftUI

struct StudentQuizCorrectFeedbackView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var activeNotice: FeedbackNotice?

    var onClose: (() -> Void)?

    init(onClose: (() -> Void)? = nil) {
        self.onClose = onClose
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentQuizProgressHeader(onClose: close)

            VStack(alignment: .leading, spacing: 0) {
                Text(QuizQuestionContent.subtitle)
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(QuizQuestionPalette.muted)
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .frame(height: 44, alignment: .topLeading)

                StudentQuizQuestionCard(onSpeakerTap: {
                    activeNotice = FeedbackNotice(
                        title: "발음 듣기",
                        message: "발음 재생 기능은 아직 연결되지 않았어요."
                    )
                })
                .padding(.bottom, 16)

                VStack(spacing: 8) {
                    ForEach(Array(QuizQuestionContent.choices.enumerated()), id: \.offset) { index, choice in
                        StudentQuizResultAnswerChoice(
                            index: index,
                            text: choice,
                            isCorrect: index == QuizQuestionContent.correctChoiceIndex
                        )
                    }
                }
                .padding(.bottom, 24)

                Spacer(minLength: 0)

                StudentQuizCorrectFeedbackPanel {
                    activeNotice = FeedbackNotice(
                        title: "안내",
                        message: "다음 문제 화면은 아직 연결되지 않았어요."
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 32)
            .frame(maxWidth: 560, maxHeight: .infinity, alignment: .top)
            .frame(maxWidth: .infinity)
        }
        .ignoresSafeArea(edges: .bottom)
        .foregroundStyle(QuizQuestionPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert(item: $activeNotice) { notice in
            Alert(
                title: Text(notice.title),
                message: Text(notice.message),
                dismissButton: .default(Text("확인"))
            )
        }
    }

    private func close() {
        if let onClose {
            onClose()
        } else {
            dismiss()
        }
    }
}

private struct FeedbackNotice: Identifiable {
    let title: String
    let message: String

    var id: String { title }
}

#Preview("4지선다 정답") {
    StudentQuizCorrectFeedbackView()
}
