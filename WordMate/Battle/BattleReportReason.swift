enum BattleReportReason: String, CaseIterable {
    case cheating = "부정 행위 (매크로·비정상적으로 빠른 정답)"
    case reaction = "불쾌한 리액션"
    case wordPack = "부적절한 단어팩·단어"
    case other = "기타"

    var title: String { rawValue }
}
