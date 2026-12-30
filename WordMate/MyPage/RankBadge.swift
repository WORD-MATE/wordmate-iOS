struct RankBadge: Identifiable {
    let title: String
    let detail: String
    let medal: RankMedal

    var id: String { title }

    static let recent: [RankBadge] = [
        .init(title: "10월 5주차 주간 상위 10%", detail: "최종 28위 · 11.02 받음", medal: .topTenPercent),
        .init(title: "10월 3주차 주간 동", detail: "최종 3위 · 10.19 받음", medal: .bronze),
        .init(title: "10월 2주차 주간 상위 10%", detail: "최종 25위 · 10.12 받음", medal: .topTenPercent)
    ]
}
