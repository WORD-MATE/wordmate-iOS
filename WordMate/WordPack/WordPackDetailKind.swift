enum WordPackDetailKind {
    case basic
    case mine

    var title: String {
        switch self {
        case .basic: "수능 필수 영단어 Day 12"
        case .mine: "중간고사 대비"
        }
    }

    var selectedFavoriteIcon: String {
        switch self {
        case .basic: "WordPackDetailFavoriteOutlinedIcon"
        case .mine: "WordPackDetailFavoriteSelectedIcon"
        }
    }

    var summary: String {
        switch self {
        case .basic: "기본 단어팩 · 24단어 · 고2 수준 핵심 어휘 24개"
        case .mine: "내 단어팩 · 24단어 · 수행평가 전에 다시 볼 것"
        }
    }
}
