struct BattleParticipant: Identifiable {
    let id: Int
    let name: String
    let info: String
    var isHost = false
    var isMe = false
}

struct BattleRoom {
    let code: String
    let participants: [BattleParticipant]
    let capacity = 8
    let details = [
        ("단어팩", "수능 필수 영단어 Day 12"),
        ("문제 방식", "영어 4지선다"),
        ("문항", "10문항 · 문항당 10초")
    ]

    static let hosting = BattleRoom(
        code: "K7Q2MX",
        participants: [
            .init(id: 0, name: "한국", info: "2학년 2반 · 실버", isHost: true, isMe: true),
            .init(id: 1, name: "양지우", info: "1학년 3반 · 골드")
        ]
    )

    static let joined = BattleRoom(
        code: "090328",
        participants: [
            .init(id: 0, name: "한국", info: "1학년 1반 · 골드", isHost: true),
            .init(id: 1, name: "한국", info: "2학년 2반 · 실버", isMe: true),
            .init(id: 2, name: "한국", info: "2학년 2반 · 골드"),
            .init(id: 3, name: "한국", info: "3학년 3반 · 골드")
        ]
    )
}
