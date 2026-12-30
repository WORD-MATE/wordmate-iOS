struct DailyWord {
    let word: String
    let meaning: String
    let example: String

    static let samples: [DailyWord] = [
        .init(word: "habit", meaning: "습관", example: "Reading before bed is a good habit."),
        .init(word: "repeat", meaning: "반복하다", example: "Please repeat the sentence."),
        .init(word: "shape", meaning: "형성하다, 모양", example: "Experiences shape our personality.")
    ]
}
