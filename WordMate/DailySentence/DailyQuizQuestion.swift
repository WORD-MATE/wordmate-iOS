struct DailyQuizQuestion {
    let kind: String
    let prompt: String
    let choices: [String]
    let correctIndex: Int
    let explanation: String
    let number: Int
    let total: Int

    static let sample = DailyQuizQuestion(
        kind: "뜻 맞추기",
        prompt: "문장에서 \"shape\"의 뜻으로 알맞은 것은?",
        choices: ["모양을 그리다", "형성하다", "자르다", "숨기다"],
        correctIndex: 1,
        explanation: "여기서 shape는 동사로 \"형성하다, 만들어 가다\"라는 뜻이에요.",
        number: 2,
        total: 3
    )
}
