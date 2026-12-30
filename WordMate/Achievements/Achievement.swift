import CoreGraphics

struct Achievement: Identifiable {
    enum Status {
        case achieved(date: String)
        case inProgress(current: Int, goal: Int)
    }

    let title: String
    let category: String
    let detail: String
    let icon: String
    var iconSize = CGSize(width: 28, height: 28)
    var dimsIcon = false
    let status: Status

    var id: String { title }

    var isAchieved: Bool {
        if case .achieved = status { return true }
        return false
    }

    static let samples: [Achievement] = [
        .init(title: "7일 연속 학습", category: "학습", detail: "7일 동안 하루도 빠짐없이 학습",
              icon: "AchievementStreakIcon", status: .achieved(date: "2026.11.07")),
        .init(title: "함께 공부해요", category: "친구", detail: "친구 5명 만들기",
              icon: "AchievementFriendsIcon", iconSize: CGSize(width: 26.833, height: 18.317),
              status: .achieved(date: "2026.10.20")),
        .init(title: "첫 승리", category: "대결", detail: "대결에서 처음으로 1위",
              icon: "AchievementWinIcon", status: .achieved(date: "2026.09.15")),
        .init(title: "나만의 단어팩", category: "학습", detail: "내 단어팩을 처음 만들었어요",
              icon: "AchievementPackIcon", status: .achieved(date: "2026.05.02")),
        .init(title: "단어 100개", category: "학습", detail: "단어 100개를 학습",
              icon: "AchievementWordsIcon", status: .achieved(date: "2026.04.11")),
        .init(title: "첫걸음", category: "학습", detail: "처음으로 학습을 끝까지 마쳤어요",
              icon: "AchievementFirstIcon", status: .achieved(date: "2026.03.04")),
        .init(title: "아침형 학습자", category: "오늘의 문장", detail: "오늘의 문장 퀴즈를 7일 연속 완료",
              icon: "XPSunIcon", iconSize: CGSize(width: 23.184, height: 23.31), dimsIcon: true,
              status: .inProgress(current: 6, goal: 7)),
        .init(title: "단어 1000개", category: "학습", detail: "단어 1,000개를 학습",
              icon: "AchievementWordsIcon", status: .inProgress(current: 640, goal: 1000)),
        .init(title: "대결 10승", category: "대결", detail: "대결에서 1위를 10번",
              icon: "AchievementBattleIcon", dimsIcon: true, status: .inProgress(current: 3, goal: 10)),
        .init(title: "30일 연속 학습", category: "학습", detail: "30일 동안 하루도 빠짐없이 학습",
              icon: "AchievementStreakIcon", status: .inProgress(current: 7, goal: 30)),
        .init(title: "오답 정복", category: "학습", detail: "오답노트에서 단어 10개를 졸업",
              icon: "AchievementWrongIcon", dimsIcon: true, status: .inProgress(current: 2, goal: 10))
    ]
}
