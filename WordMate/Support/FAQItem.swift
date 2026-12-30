struct FAQItem: Identifiable {
    let question: String
    let category: String

    var id: String { question }

    static let categories = ["전체", "계정", "학습", "대결·랭킹"]

    static let samples: [FAQItem] = [
        .init(question: "이름이나 반이 틀리게 나와요", category: "계정"),
        .init(question: "오답노트에서 단어가 사라졌어요", category: "학습"),
        .init(question: "랭킹에 제 이름이 안 보여요", category: "대결·랭킹"),
        .init(question: "대결했는데 XP가 안 들어왔어요", category: "대결·랭킹"),
        .init(question: "발음 듣기 소리가 안 나와요", category: "학습")
    ]
}
