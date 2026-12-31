struct SolvedWord: Identifiable {
    let word: String
    let meaning: String
    var isCorrect = true

    var id: String { word }

    static let samples: [SolvedWord] = [
        .init(word: "abandon", meaning: "버리다, 포기하다"),
        .init(word: "accurate", meaning: "정확한", isCorrect: false),
        .init(word: "achieve", meaning: "성취하다, 이루다"),
        .init(word: "adapt", meaning: "적응하다, 각색하다"),
        .init(word: "adequate", meaning: "충분한, 적절한"),
        .init(word: "analyze", meaning: "분석하다"),
        .init(word: "anticipate", meaning: "예상하다, 기대하다"),
        .init(word: "apparent", meaning: "명백한, 겉보기의", isCorrect: false),
        .init(word: "assume", meaning: "가정하다, 떠맡다"),
        .init(word: "attempt", meaning: "시도하다, 시도"),
        .init(word: "benefit", meaning: "이익, 혜택을 주다"),
        .init(word: "capable", meaning: "~할 수 있는, 유능한"),
        .init(word: "consequence", meaning: "결과, 중요성"),
        .init(word: "consistent", meaning: "일관된, 한결같은", isCorrect: false),
        .init(word: "contribute", meaning: "기여하다, 기부하다"),
        .init(word: "crucial", meaning: "결정적인, 중대한"),
        .init(word: "decline", meaning: "감소하다, 거절하다"),
        .init(word: "distinguish", meaning: "구별하다"),
        .init(word: "efficient", meaning: "효율적인"),
        .init(word: "emerge", meaning: "나타나다, 드러나다")
    ]
}
