import SwiftUI

struct StudentQuizWrongAnswerChoice: View {
    enum Result: Equatable {
        case incorrect
        case correct
        case inactive
    }

    let index: Int
    let text: String
    let result: Result

    private var isEmphasized: Bool {
        result != .inactive
    }

    var body: some View {
        HStack(spacing: 12) {
            Text("\(index + 1)")
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(numberColor)
                .frame(width: 14, alignment: .leading)

            Text(text)
                .font(.system(size: 16, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(textColor)

            Spacer(minLength: 0)

            if result != .inactive {
                Circle()
                    .fill(result == .incorrect ? QuizQuestionPalette.wrong : QuizQuestionPalette.lime)
                    .frame(width: 24, height: 24)
                    .overlay {
                        Image(result == .incorrect ? "LearningWrongIcon" : "LearningCheckIcon")
                            .resizable()
                            .frame(width: 14, height: 14)
                    }
                    .accessibilityHidden(true)
            }
        }
        .padding(.leading, 18)
        .padding(.trailing, 16)
        .frame(maxWidth: .infinity, minHeight: 56, maxHeight: 56)
        .background(isEmphasized ? QuizQuestionPalette.progressTrack : QuizQuestionPalette.card, in: RoundedRectangle(cornerRadius: 6))
        .opacity(result == .inactive ? 0.4 : 1)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("보기 \(index + 1), \(text)")
        .accessibilityValue(accessibilityResult)
    }

    private var numberColor: Color {
        switch result {
        case .incorrect: QuizQuestionPalette.wrong
        case .correct, .inactive: QuizQuestionPalette.muted
        }
    }

    private var textColor: Color {
        result == .incorrect ? QuizQuestionPalette.wrong : QuizQuestionPalette.ink
    }

    private var accessibilityResult: String {
        switch result {
        case .incorrect: "선택한 오답"
        case .correct: "정답"
        case .inactive: "비활성 보기"
        }
    }
}
