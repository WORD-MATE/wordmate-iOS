import SwiftUI

struct StudentQuizWrongFeedbackView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var activeNotice: WrongFeedbackNotice?

    var onClose: (() -> Void)?

    init(onClose: (() -> Void)? = nil) {
        self.onClose = onClose
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentQuizProgressHeader(onClose: close, currentQuestion: 2)

            VStack(alignment: .leading, spacing: 0) {
                Text("수능 필수 영단어 Day 12 · 4지선다")
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(QuizQuestionPalette.muted)
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .frame(height: 44, alignment: .topLeading)

                StudentQuizWrongQuestionCard(onSpeakerTap: {
                    activeNotice = WrongFeedbackNotice(
                        title: "발음 듣기",
                        message: "발음 재생 기능은 아직 연결되지 않았어요."
                    )
                })
                .padding(.bottom, 16)

                VStack(spacing: 8) {
                    ForEach(Array(QuizWrongAnswerContent.choices.enumerated()), id: \.offset) { index, choice in
                        StudentQuizWrongAnswerChoice(
                            index: index,
                            text: choice,
                            result: result(for: index)
                        )
                    }
                }
                .padding(.bottom, 24)

                Spacer(minLength: 0)

                StudentQuizWrongFeedbackPanel {
                    activeNotice = WrongFeedbackNotice(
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

    private func result(for index: Int) -> StudentQuizWrongAnswerChoice.Result {
        if index == QuizWrongAnswerContent.selectedWrongChoiceIndex {
            return .incorrect
        }
        if index == QuizWrongAnswerContent.correctChoiceIndex {
            return .correct
        }
        return .inactive
    }

    private func close() {
        if let onClose {
            onClose()
        } else {
            dismiss()
        }
    }
}

private struct WrongFeedbackNotice: Identifiable {
    let title: String
    let message: String

    var id: String { title }
}

#Preview("4지선다 오답") {
    StudentQuizWrongFeedbackView()
}
