import CoreGraphics

enum XPCategory: String {
    case study = "학습"
    case battle = "대결"
    case sentence = "오늘의 문장"
    case mission = "미션"
    case adjustment = "운영 조정"

    var icon: (name: String, size: CGSize, x: CGFloat, y: CGFloat) {
        switch self {
        case .study: ("AchievementWordsIcon", CGSize(width: 24, height: 24), 0, 0)
        case .battle: ("XPBoltIcon", CGSize(width: 15.59, height: 22.079), 4.205, 0.96)
        case .sentence: ("XPSunIcon", CGSize(width: 19.872, height: 19.98), 2.064, 2.01)
        case .mission: ("XPMissionIcon", CGSize(width: 22.205, height: 22.342), 1.5, 0.229)
        case .adjustment: ("XPGearIcon", CGSize(width: 21.28, height: 21.141), 1, 1)
        }
    }
}

struct XPEntry: Identifiable {
    let id: Int
    let title: String
    let category: XPCategory
    let time: String
    let amount: Int
}

struct XPDay: Identifiable {
    let title: String
    let entries: [XPEntry]

    var id: String { title }
    var total: Int { entries.reduce(0) { $0 + $1.amount } }

    static let samples: [XPDay] = [
        XPDay(title: "오늘 · 11월 8일", entries: [
            XPEntry(id: 0, title: "수능 필수 영단어 Day 12 · 4지선다 17/20", category: .study, time: "07:40", amount: 34),
            XPEntry(id: 1, title: "미션 완료 · 대결 1회 참여", category: .mission, time: "07:20", amount: 15)
        ]),
        XPDay(title: "11월 7일 (토)", entries: [
            XPEntry(id: 2, title: "대결 1위 · 수능 필수 영단어 Day 12", category: .battle, time: "21:10", amount: 30),
            XPEntry(id: 3, title: "중간고사 대비 · 직접 입력 9/15", category: .study, time: "12:20", amount: 18),
            XPEntry(id: 4, title: "오늘의 문장 퀴즈 완료", category: .sentence, time: "07:50", amount: 10)
        ]),
        XPDay(title: "11월 6일 (금)", entries: [
            XPEntry(id: 5, title: "대결 3위 · 교과서 2학년 3단원", category: .battle, time: "20:40", amount: 5),
            XPEntry(id: 6, title: "대결 오류로 빠진 XP 보정", category: .adjustment, time: "10:00", amount: 25),
            XPEntry(id: 7, title: "오늘의 문장 퀴즈 완료", category: .sentence, time: "07:45", amount: 10)
        ]),
        XPDay(title: "11월 5일 (목)", entries: [
            XPEntry(id: 8, title: "빠른 대결 2위", category: .battle, time: "19:30", amount: 5),
            XPEntry(id: 9, title: "교과서 2학년 3단원 · 플래시카드 21/24", category: .study, time: "11:10", amount: 21),
            XPEntry(id: 10, title: "미션 완료 · 단어 20개 학습", category: .mission, time: "09:00", amount: 20)
        ]),
        XPDay(title: "11월 4일 (수)", entries: [
            XPEntry(id: 11, title: "수능 필수 영단어 Day 11 · 4지선다 19/20", category: .study, time: "08:30", amount: 38)
        ]),
        XPDay(title: "11월 3일 (화)", entries: [
            XPEntry(id: 12, title: "대결 중 나감 · IT 기술 영어", category: .battle, time: "18:00 · 대결 중 나가서 XP 없음", amount: 0)
        ]),
        XPDay(title: "11월 2일 (월)", entries: [
            XPEntry(id: 13, title: "반복 대결 점수 회수", category: .adjustment, time: "15:00", amount: -40)
        ])
    ]
}
