import SwiftUI

struct StudentMultipleChoiceQuestionView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedOption: Int?
    @State private var showsCorrectFeedback = false
    @State private var showsWrongFeedback = false
    @State private var showsNotice = false

    @ViewBuilder
    var body: some View {
        Group {
            if showsCorrectFeedback {
                StudentQuizCorrectFeedbackView {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showsCorrectFeedback = false
                    }
                }
                .transition(.opacity)
            } else if showsWrongFeedback {
                StudentQuizWrongFeedbackView {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showsWrongFeedback = false
                        selectedOption = nil
                    }
                }
                .transition(.opacity)
            } else {
                questionContent
                    .transition(.opacity)
            }
        }
        .foregroundStyle(QuizQuestionPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert("발음 듣기", isPresented: $showsNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("발음 재생 기능은 아직 연결되지 않았어요.")
        }
    }

    private var questionContent: some View {
        VStack(spacing: 0) {
            StudentQuizProgressHeader(onClose: { dismiss() })

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Text(QuizQuestionContent.subtitle)
                        .font(.system(size: 13, weight: .regular))
                        .tracking(-0.15)
                        .foregroundStyle(QuizQuestionPalette.muted)
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                        .frame(height: 44, alignment: .topLeading)

                    StudentQuizQuestionCard(onSpeakerTap: { showsNotice = true })
                        .padding(.bottom, 16)

                    VStack(spacing: 8) {
                        ForEach(Array(QuizQuestionContent.choices.enumerated()), id: \.offset) { index, choice in
                            StudentQuizAnswerChoice(
                                index: index,
                                text: choice,
                                isSelected: selectedOption == index,
                                onSelect: { selectAnswer(at: index) }
                            )
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 32)
                .frame(maxWidth: 560, alignment: .leading)
                .frame(maxWidth: .infinity, alignment: .top)
            }
            .scrollIndicators(.hidden)
        }
    }

    private func selectAnswer(at index: Int) {
        withAnimation(.easeInOut(duration: 0.2)) {
            if index == QuizQuestionContent.correctChoiceIndex {
                showsCorrectFeedback = true
            } else {
                selectedOption = index
                showsWrongFeedback = true
            }
        }
    }
}

#Preview("4지선다") {
    StudentMultipleChoiceQuestionView()
}
