import SwiftUI

enum QuizResultPalette {
    static let muted = Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
    static let secondaryButton = Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255)
    static let divider = Color(red: 229 / 255, green: 231 / 255, blue: 234 / 255)
}

enum QuizResultContent {
    static let subtitle = QuizQuestionContent.subtitle
    static let title = "조금만 더 하면 돼요"
    static let correctCount = 1
    static let incorrectCount = 1
    static let earnedXP = 1

    static let words: [QuizResultWord] = [
        QuizResultWord(
            word: QuizQuestionContent.word,
            meaning: QuizQuestionContent.choices[QuizQuestionContent.correctChoiceIndex],
            derivatives: "각색하다",
            isCorrect: true
        ),
        QuizResultWord(
            word: QuizWrongAnswerContent.word,
            meaning: QuizWrongAnswerContent.choices[QuizWrongAnswerContent.correctChoiceIndex],
            derivatives: "시도",
            isCorrect: false
        )
    ]
}

struct QuizResultWord: Identifiable {
    let word: String
    let meaning: String
    let derivatives: String
    let isCorrect: Bool

    var id: String { word }
}
