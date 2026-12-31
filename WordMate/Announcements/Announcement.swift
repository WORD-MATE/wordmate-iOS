struct Announcement: Identifiable {
    let title: String
    let date: String
    var isPinned = false
    var isUnread = false
    var body: String?

    var id: String { title }

    static let samples: [Announcement] = [
        .init(title: "11월 12일 새벽 서버 점검 안내", date: "2026.11.02", isPinned: true, isUnread: true,
              body: """
              더 안정적인 서비스를 위해 서버 점검을 진행해요.

              • 일시: 11월 12일(목) 02:00 ~ 04:00
              • 내용: 데이터베이스 업그레이드, 실시간 대결 서버 개선

              점검 중에는 앱과 웹을 이용할 수 없어요. 진행 중인 학습은 자동 저장되니 점검이 끝난 뒤 이어서 하면 돼요.
              """),
        .init(title: "이용약관 개정 안내 (11월 15일 시행)", date: "2026.10.25", isPinned: true),
        .init(title: "2학기 기말고사 대비 단어팩이 추가됐어요", date: "2026.10.28"),
        .init(title: "오늘의 문장 퀴즈가 3문제로 늘었어요", date: "2026.10.14")
    ]
}
