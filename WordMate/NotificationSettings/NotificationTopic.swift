struct NotificationTopic: Identifiable {
    let title: String
    let detail: String

    var id: String { title }

    static let all: [NotificationTopic] = [
        .init(title: "학습 리마인더", detail: "정한 시간에 오늘 학습을 알려 줘요"),
        .init(title: "오늘의 문장", detail: "매일 아침 새 문장이 올라오면 알려 줘요"),
        .init(title: "대결·랭킹", detail: "대결 초대, 순위 하락, 주간 랭킹 마감 결과"),
        .init(title: "친구", detail: "친구 요청, 업적 달성"),
        .init(title: "공지", detail: "점검·업데이트·이벤트 공지")
    ]
}
