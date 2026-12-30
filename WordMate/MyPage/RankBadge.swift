struct RankBadgeMonth: Identifiable {
    let title: String
    let badges: [RankBadge]

    var id: String { title }

    static let samples: [RankBadgeMonth] = [
        .init(title: "2026년 11월", badges: [
            .init(title: "10월 5주차 주간 상위 10%", detail: "최종 28위 · 11.02 받음", medal: .topTenPercent)
        ]),
        .init(title: "2026년 10월", badges: [
            .init(title: "10월 3주차 주간 동", detail: "최종 3위 · 10.19 받음", medal: .bronze),
            .init(title: "10월 2주차 주간 상위 10%", detail: "최종 25위 · 10.12 받음", medal: .topTenPercent),
            .init(title: "9월 월간 상위 10%", detail: "최종 19위 · 10.01 받음", medal: .topTenPercent)
        ]),
        .init(title: "2026년 9월", badges: [
            .init(title: "9월 4주차 주간 은", detail: "최종 2위 · 09.28 받음", medal: .silver),
            .init(title: "9월 3주차 주간 상위 10%", detail: "최종 17위 · 09.21 받음", medal: .topTenPercent),
            .init(title: "9월 1주차 주간 상위 10%", detail: "최종 30위 · 09.07 받음", medal: .topTenPercent),
            .init(title: "8월 월간 상위 10%", detail: "최종 14위 · 09.01 받음", medal: .topTenPercent)
        ]),
        .init(title: "2026년 8월", badges: [
            .init(title: "8월 4주차 주간 금", detail: "최종 1위 · 08.31 받음", medal: .gold),
            .init(title: "8월 2주차 주간 상위 10%", detail: "최종 22위 · 08.17 받음", medal: .topTenPercent)
        ])
    ]
}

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
