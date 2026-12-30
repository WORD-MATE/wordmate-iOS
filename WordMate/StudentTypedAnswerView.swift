import SwiftUI

struct StudentTypedAnswerView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var answer = ""
    @State private var submittedWrongAnswer: String?
    @State private var showsExitSheet = false
    @State private var noticeTitle = ""
    @State private var showsNotice = false

    var onQuit: (() -> Void)?

    private var trimmedAnswer: String {
        answer.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var body: some View {
        Group {
            if let submittedWrongAnswer {
                StudentTypedAnswerWrongView(
                    submittedAnswer: submittedWrongAnswer,
                    onClose: { showsExitSheet = true }
                )
            } else {
                questionContent
            }
        }
        .studentLearningExitOverlay(
            isPresented: $showsExitSheet,
            savedQuestionCount: submittedWrongAnswer == nil ? 0 : 1,
            onQuit: quit
        )
    }

    private var questionContent: some View {
        VStack(spacing: 0) {
            StudentQuizProgressHeader(
                onClose: { showsExitSheet = true },
                completedQuestions: 0
            )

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

                StudentTypedAnswerField(text: $answer, onSubmit: confirm)

                Spacer(minLength: 24)

                StudentTypedAnswerConfirmButton(isEnabled: !trimmedAnswer.isEmpty, onConfirm: confirm)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 32)
            .frame(maxWidth: 560, maxHeight: .infinity, alignment: .top)
            .frame(maxWidth: .infinity)
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .foregroundStyle(QuizQuestionPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert(noticeTitle, isPresented: $showsNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("이 기능은 아직 연결되지 않았어요.")
        }
    }

    private func confirm() {
        guard !trimmedAnswer.isEmpty else { return }
        if trimmedAnswer == TypedAnswerContent.answer {
            showNotice("정답 화면")
        } else {
            submittedWrongAnswer = trimmedAnswer
        }
    }

    private func showNotice(_ title: String) {
        noticeTitle = title
        showsNotice = true
    }

    private func quit() {
        if let onQuit {
            onQuit()
        } else {
            dismiss()
        }
    }
}

#Preview("직접 입력") {
    StudentTypedAnswerView()
}
