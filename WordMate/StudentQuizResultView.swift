import SwiftUI

struct StudentQuizResultView: View {
    @State private var showsIncorrectOnly = false
    @State private var showsWrongNoteNotice = false
    @State private var destination: QuizResultDestination?

    private var visibleWords: [QuizResultWord] {
        showsIncorrectOnly ? QuizResultContent.words.filter { !$0.isCorrect } : QuizResultContent.words
    }

    var body: some View {
        Group {
            if let destination {
                switch destination {
                case .home:
                    StudentMainView()
                case .retryWrong:
                    StudentMultipleChoiceQuestionView(resultRetry: .wrongOnly) {
                        self.destination = nil
                    }
                case .retryAll:
                    StudentMultipleChoiceQuestionView(resultRetry: .all) {
                        self.destination = nil
                    }
                }
            } else {
                resultContent
            }
        }
        .foregroundStyle(QuizQuestionPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert("오답노트", isPresented: $showsWrongNoteNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("틀린 단어를 오답노트에서 다시 확인할 수 있어요.")
        }
    }

    private var resultContent: some View {
        VStack(spacing: 0) {
            header

            ScrollView {
                VStack(alignment: .leading, spacing: 36) {
                    summarySection
                    wordList
                }
                .padding(.horizontal, 20)
                .padding(.top, 7)
                .padding(.bottom, 24)
                .frame(maxWidth: 560, alignment: .leading)
                .frame(maxWidth: .infinity)
            }
            .scrollIndicators(.hidden)
        }
        .accessibilityIdentifier("quiz-result-screen")
    }

    private var summarySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(QuizResultContent.subtitle)
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(QuizResultPalette.muted)
                .frame(height: 23, alignment: .topLeading)

            Text(QuizResultContent.title)
                .font(.system(size: 28, weight: .heavy))
                .tracking(-0.98)
                .frame(height: 42, alignment: .topLeading)

            StudentQuizResultScore()

            StudentQuizResultStats()
                .padding(.top, 8)

            StudentQuizResultActions(
                onWrongOnly: { destination = .retryWrong },
                onRetryAll: { destination = .retryAll },
                onHome: { destination = .home }
            )

            Button {
                showsWrongNoteNotice = true
            } label: {
                HStack(spacing: 2) {
                    Text("틀린 1개는 오답노트에 담았어요")
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .semibold))
                }
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(QuizResultPalette.muted)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .frame(maxWidth: .infinity, alignment: .center)
        }
    }

    private var header: some View {
        HStack {
            Button {
                destination = .home
            } label: {
                Image("QuizQuestionCloseIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("홈으로")

            Spacer()
        }
        .padding(.horizontal, 12)
        .frame(height: 56)
        .background(Color.white)
    }

    private var wordList: some View {
        VStack(spacing: 0) {
            HStack {
                Text("푼 단어 \(QuizResultContent.words.count)")
                    .font(.system(size: 16, weight: .semibold))
                    .tracking(-0.2)

                Spacer(minLength: 8)

                Button {
                    withAnimation(.easeInOut(duration: 0.18)) {
                        showsIncorrectOnly.toggle()
                    }
                } label: {
                    HStack(spacing: 6) {
                        Text("틀린 단어만")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(QuizResultPalette.muted)
                        ZStack(alignment: showsIncorrectOnly ? .trailing : .leading) {
                            Capsule().fill(QuizQuestionPalette.progressTrack)
                            Circle()
                                .fill(Color.white)
                                .frame(width: 20, height: 20)
                                .padding(.horizontal, 3)
                        }
                        .frame(width: 44, height: 26)
                    }
                }
                .buttonStyle(.plain)
                .accessibilityLabel("틀린 단어만 보기")
                .accessibilityValue(showsIncorrectOnly ? "켜짐" : "꺼짐")
            }
            .frame(height: 24)

            VStack(spacing: 0) {
                ForEach(Array(visibleWords.enumerated()), id: \.offset) { index, word in
                    StudentQuizResultWordRow(word: word)
                        .overlay(alignment: .bottom) {
                            if index < visibleWords.count - 1 {
                                Rectangle()
                                    .fill(QuizResultPalette.divider)
                                    .frame(height: 1)
                            }
                        }
                }
            }
            .padding(.top, 8)
            .overlay(alignment: .top) {
                Rectangle()
                    .fill(QuizResultPalette.divider)
                    .frame(height: 1)
                    .offset(y: 8)
            }
        }
        .animation(.easeInOut(duration: 0.18), value: showsIncorrectOnly)
    }
}

private enum QuizResultDestination {
    case home
    case retryWrong
    case retryAll
}

#Preview("퀴즈 종료") {
    StudentQuizResultView()
}
