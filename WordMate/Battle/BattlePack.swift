struct BattlePack: Identifiable, Equatable {
    enum Source: String {
        case basic = "기본 단어팩"
        case mine = "내 단어팩"
    }

    let title: String
    let source: Source
    let wordCount: Int

    var id: String { title }
    var summary: String { "\(source.rawValue) · \(wordCount)단어" }

    static let samples: [BattlePack] = [
        .init(title: "수능 필수 영단어 Day 12", source: .basic, wordCount: 24),
        .init(title: "중간고사 대비", source: .mine, wordCount: 18),
        .init(title: "교과서 2학년 3단원", source: .basic, wordCount: 32),
        .init(title: "IT 기술 영어", source: .basic, wordCount: 40),
        .init(title: "토익 빈출 동사", source: .basic, wordCount: 50)
    ]
}
