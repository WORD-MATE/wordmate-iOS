struct Achievement: Identifiable {
    enum Status {
        case achieved(date: String)
        case inProgress(current: Int, goal: Int)
    }

    let title: String
    let category: String
    let detail: String
    let icon: AchievementIconKind
    var dimsIcon = false
    let status: Status

    var id: String { title }

    var isAchieved: Bool {
        if case .achieved = status { return true }
        return false
    }

    static let samples: [Achievement] = [
        .init(title: "7일 연속 학습", category: "학습", detail: "7일 동안 하루도 빠짐없이 학습",
              icon: .streak, status: .achieved(date: "2026.11.07")),
        .init(title: "함께 공부해요", category: "친구", detail: "친구 5명 만들기",
              icon: .friends,
              status: .achieved(date: "2026.10.20")),
        .init(title: "첫 승리", category: "대결", detail: "대결에서 처음으로 1위",
              icon: .win, status: .achieved(date: "2026.09.15")),
        .init(title: "나만의 단어팩", category: "학습", detail: "내 단어팩을 처음 만들었어요",
              icon: .pack, status: .achieved(date: "2026.05.02")),
        .init(title: "단어 100개", category: "학습", detail: "단어 100개를 학습",
              icon: .words, status: .achieved(date: "2026.04.11")),
        .init(title: "첫걸음", category: "학습", detail: "처음으로 학습을 끝까지 마쳤어요",
              icon: .first, status: .achieved(date: "2026.03.04")),
        .init(title: "아침형 학습자", category: "오늘의 문장", detail: "오늘의 문장 퀴즈를 7일 연속 완료",
              icon: .morning, dimsIcon: true,
              status: .inProgress(current: 6, goal: 7)),
        .init(title: "단어 1000개", category: "학습", detail: "단어 1,000개를 학습",
              icon: .words, status: .inProgress(current: 640, goal: 1000)),
        .init(title: "대결 10승", category: "대결", detail: "대결에서 1위를 10번",
              icon: .battle, dimsIcon: true, status: .inProgress(current: 3, goal: 10)),
        .init(title: "30일 연속 학습", category: "학습", detail: "30일 동안 하루도 빠짐없이 학습",
              icon: .streak, status: .inProgress(current: 7, goal: 30)),
        .init(title: "오답 정복", category: "학습", detail: "오답노트에서 단어 10개를 졸업",
              icon: .wrong, dimsIcon: true, status: .inProgress(current: 2, goal: 10))
    ]
}
