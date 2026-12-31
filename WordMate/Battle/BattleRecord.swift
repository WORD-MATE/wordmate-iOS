struct BattleRecord: Identifiable {
    enum Placement {
        case rank(Int)
        case left

        var title: String {
            switch self {
            case .rank(let rank): "\(rank)위"
            case .left: "이탈"
            }
        }
    }

    let title: String
    let date: String
    let participantCount: Int
    let score: Int
    let placement: Placement

    var id: String { "\(date)-\(title)" }
    var summary: String { "\(date) · \(participantCount)명 중" }
    var scoreText: String { "\(score.formatted(.number.grouping(.automatic)))점" }

    static let samples: [BattleRecord] = [
        .init(title: "수능 필수 영단어 Day 12", date: "11.07", participantCount: 4, score: 1320, placement: .rank(1)),
        .init(title: "교과서 2학년 3단원", date: "11.06", participantCount: 6, score: 980, placement: .rank(3)),
        .init(title: "빠른 대결", date: "11.05", participantCount: 2, score: 1105, placement: .rank(2)),
        .init(title: "IT 기술 영어", date: "11.03", participantCount: 5, score: 410, placement: .left)
    ]
}
