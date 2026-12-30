struct DailyWord {
    let word: String
    let meaning: String
    let example: String?

    static let samples: [DailyWord] = [
        .init(word: "habit", meaning: "습관", example: "Reading before bed is a good habit."),
        // Figma에 2번 어휘 화면이 없어, 문장과 해석에 있는 표현만 사용합니다.
        .init(word: "repeated", meaning: "반복되는", example: nil),
        .init(word: "shape", meaning: "형성하다, 모양", example: "Experiences shape our personality.")
    ]
}
