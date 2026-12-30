struct Friend: Identifiable {
    let id: Int
    let name: String
    let detail: String

    static let friends = [
        "2학년 2반 · Lv.23 골드",
        "2학년 2반 · Lv.22 골드",
        "2학년 2반 · Lv.21 실버",
        "2학년 2반 · Lv.20 실버",
        "2학년 2반 · Lv.19 실버"
    ].enumerated().map { Friend(id: $0.offset, name: "한국", detail: $0.element) }
}
