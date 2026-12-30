struct StudyRecord: Identifiable {
    let id: Int
    let mode: String
    let date: String
    let title: String
    let accuracy: Int
    let detail: String
    let wrongCount: Int

    static let samples: [StudyRecord] = [
        .init(id: 0, mode: "4지선다", date: "11월 8일", title: "수능 필수 영단어 Day 12", accuracy: 85, detail: "17/20 정답 · 영→한", wrongCount: 3),
        .init(id: 1, mode: "직접 입력", date: "11월 7일", title: "중간고사 대비", accuracy: 60, detail: "9/15 정답 · 한→영", wrongCount: 6),
        .init(id: 2, mode: "플래시카드", date: "11월 5일", title: "교과서 2학년 3단원", accuracy: 88, detail: "21/24 정답 · 영→한", wrongCount: 3)
    ]
}
