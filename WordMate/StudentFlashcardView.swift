import SwiftUI

struct StudentFlashcardView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isFlipped: Bool
    @State private var showsExitSheet = false
    @State private var noticeTitle = ""
    @State private var showsNotice = false

    private let onQuit: (() -> Void)?

    init(initiallyFlipped: Bool = false, onQuit: (() -> Void)? = nil) {
        _isFlipped = State(initialValue: initiallyFlipped)
        self.onQuit = onQuit
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentQuizProgressHeader(
                onClose: { showsExitSheet = true },
                completedQuestions: 0
            )

            VStack(alignment: .leading, spacing: 0) {
                Text(FlashcardContent.subtitle)
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(QuizQuestionPalette.muted)
                    .frame(height: 44, alignment: .topLeading)

                speakerButton
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(.top, -12)
                    .padding(.bottom, 8)

                StudentFlashcard(isFlipped: $isFlipped)

                Spacer(minLength: 24)

                HStack(spacing: 8) {
                    answerButton("몰라요", fill: Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255), color: QuizQuestionPalette.ink)
                    answerButton("알아요", fill: QuizQuestionPalette.lime, color: Color(red: 11 / 255, green: 12 / 255, blue: 14 / 255))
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
        .studentLearningExitOverlay(isPresented: $showsExitSheet, savedQuestionCount: 0, onQuit: quit)
        .alert(noticeTitle, isPresented: $showsNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("이 기능은 아직 연결되지 않았어요.")
        }
    }

    private var speakerButton: some View {
        Button {
            showNotice("발음 듣기")
        } label: {
            StudentQuizSpeakerIcon()
                .frame(width: 40, height: 40)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(FlashcardContent.word) 발음 듣기")
    }

    private func answerButton(_ title: String, fill: Color, color: Color) -> some View {
        Button {
            showNotice(title)
        } label: {
            Text(title)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(color)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(fill, in: RoundedRectangle(cornerRadius: 6))
                .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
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

#Preview("플래시카드") {
    StudentFlashcardView()
}

#Preview("플래시카드 뒷면") {
    StudentFlashcardView(initiallyFlipped: true)
}
