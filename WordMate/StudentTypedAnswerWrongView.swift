import SwiftUI

struct StudentTypedAnswerWrongView: View {
    let submittedAnswer: String
    let onClose: () -> Void

    @State private var noticeTitle = ""
    @State private var showsNotice = false

    var body: some View {
        VStack(spacing: 0) {
            StudentQuizProgressHeader(onClose: onClose)

            VStack(alignment: .leading, spacing: 0) {
                Text(TypedAnswerContent.subtitle)
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(QuizQuestionPalette.muted)
                    .frame(height: 44, alignment: .topLeading)

                StudentQuizQuestionCard(
                    onSpeakerTap: { showNotice("발음 듣기") },
                    word: TypedAnswerContent.word,
                    derivatives: TypedAnswerContent.derivatives,
                    instruction: TypedAnswerContent.instruction
                )
                .padding(.bottom, 16)

                StudentTypedAnswerWrongResult(submittedAnswer: submittedAnswer)

                Spacer(minLength: 0)

                StudentQuizWrongFeedbackPanel(
                    onNext: { showNotice("다음") },
                    example: TypedAnswerContent.example
                )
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
        .alert(noticeTitle, isPresented: $showsNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("이 기능은 아직 연결되지 않았어요.")
        }
    }

    private func showNotice(_ title: String) {
        noticeTitle = title
        showsNotice = true
    }
}

#Preview("직접 입력 오답") {
    StudentTypedAnswerWrongView(submittedAnswer: "ㅇ", onClose: { })
}
