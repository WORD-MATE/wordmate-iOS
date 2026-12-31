struct BattleResultPlayer: Identifiable {
    let rank: Int
    let name: String
    let correctCount: Int
    let score: Int
    var isMe = false

    var id: Int { rank }
    var scoreText: String { score.formatted(.number.grouping(.automatic)) }

    static let samples: [BattleResultPlayer] = [
        .init(rank: 1, name: "한국", correctCount: 9, score: 1320, isMe: true),
        .init(rank: 2, name: "한국", correctCount: 8, score: 1210),
        .init(rank: 3, name: "한국", correctCount: 7, score: 1050),
        .init(rank: 4, name: "한국", correctCount: 6, score: 890)
    ]
}
