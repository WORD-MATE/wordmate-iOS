struct RankingEntry: Identifiable {
    enum Change {
        case blue(Int)
        case red(Int)
        case none
    }

    let rank: Int
    let name: String
    let classroom: String
    let tier: String
    let xp: Int
    var medal: RankMedal?
    var change = Change.none
    var isMe = false

    var id: Int { rank }

    static let podium: [RankingEntry] = [
        .init(rank: 1, name: "양지우", classroom: "1학년 3반", tier: "골드", xp: 1840, medal: .gold),
        .init(rank: 2, name: "양지우", classroom: "1학년 3반", tier: "골드", xp: 1732, medal: .gold),
        .init(rank: 3, name: "양지우", classroom: "1학년 3반", tier: "골드", xp: 1624, medal: .silver)
    ]

    static let others: [RankingEntry] = [
        row(4, "실버", 1549, .blue(3)),
        row(5, "실버", 1441, .blue(1), .bronze),
        row(6, "실버", 1333, .red(2)),
        row(7, "실버", 1258, .none, .topTenPercent),
        row(8, "실버", 1150, .blue(4)),
        row(9, "실버", 1042, .red(1)),
        row(10, "브론즈", 967, .blue(1), .topTenPercent),
        row(11, "브론즈", 859, .none),
        row(12, "브론즈", 751, .red(3)),
        row(13, "브론즈", 676, .blue(2)),
        row(14, "브론즈", 568, .blue(1)),
        row(15, "브론즈", 460, .red(1))
    ]

    static let me = RankingEntry(
        rank: 23, name: "한국", classroom: "2학년 2반", tier: "실버", xp: 412,
        medal: .gold, change: .blue(5), isMe: true
    )

    private static func row(
        _ rank: Int, _ tier: String, _ xp: Int, _ change: Change, _ medal: RankMedal? = nil
    ) -> RankingEntry {
        .init(rank: rank, name: "양지우", classroom: "1학년 3반", tier: tier, xp: xp, medal: medal, change: change)
    }
}
