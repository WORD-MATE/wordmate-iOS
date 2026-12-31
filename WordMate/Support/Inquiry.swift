struct Inquiry: Identifiable {
    struct Answer {
        let date: String
        let text: String
    }

    let title: String
    let category: String
    let date: String
    var body: String?
    var answer: Answer?

    var id: String { title }

    static let samples: [Inquiry] = [
        .init(
            title: "대결 결과 화면이 안 넘어가요",
            category: "오류 신고",
            date: "2026.11.07",
            body: "대결 끝나고 결과 화면에서 \"오답노트로\"를 누르면 아무 반응이 없어요. 아이폰 사파리예요.",
            answer: Answer(
                date: "2026.11.08",
                text: "알려 주셔서 고마워요. 사파리에서 버튼이 눌리지 않던 문제를 11월 8일 업데이트에서 고쳤어요. "
                    + "앱을 새로고침한 뒤에도 같으면 다시 알려 주세요."
            )
        ),
        .init(title: "내 단어팩을 친구에게 보낼 수 있나요?", category: "학습", date: "2026.11.08")
    ]
}
