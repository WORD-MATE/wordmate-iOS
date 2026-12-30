struct Announcement: Identifiable {
    let title: String
    let date: String
    var isPinned = false
    var isUnread = false

    var id: String { title }

    static let samples: [Announcement] = [
        .init(title: "11월 12일 새벽 서버 점검 안내", date: "2026.11.02", isPinned: true, isUnread: true),
        .init(title: "이용약관 개정 안내 (11월 15일 시행)", date: "2026.10.25", isPinned: true),
        .init(title: "2학기 기말고사 대비 단어팩이 추가됐어요", date: "2026.10.28"),
        .init(title: "오늘의 문장 퀴즈가 3문제로 늘었어요", date: "2026.10.14")
    ]
}
