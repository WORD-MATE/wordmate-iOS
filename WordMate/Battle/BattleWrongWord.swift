struct BattleWrongWord: Identifiable {
    let english: String
    let meaning: String
    let example: String

    var id: String { english }

    static let samples: [BattleWrongWord] = [
        .init(english: "anticipate", meaning: "예상하다, 기대하다", example: "We anticipate a large crowd tonight.")
    ]
}
