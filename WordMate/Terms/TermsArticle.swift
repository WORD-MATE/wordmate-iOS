struct TermsArticle {
    struct Section: Identifiable {
        let title: String
        let text: String

        var id: String { title }
    }

    let title: String
    let version: String
    let sections: [Section]

    static let service = TermsArticle(
        title: "서비스 이용약관",
        version: "v2 · 2026.09.01 시행",
        sections: [
            .init(
                title: "제1조 (목적)",
                text: "이 약관은 WORD MATE(이하 \"서비스\")를 광주소프트웨어마이스터고등학교 학생과 교사가 이용하는 데 필요한 조건과 절차를 정합니다."
            ),
            .init(
                title: "제2조 (이용 자격)",
                text: "서비스는 DataGSM 계정으로 로그인한 재학생과 교직원만 이용할 수 있어요. 졸업하거나 학적이 바뀌면 이용이 제한될 수 있어요."
            ),
            .init(
                title: "제3조 (실명 표시)",
                text: "랭킹과 대결에서는 이름·학년·반이 다른 이용자에게 보여요. 마이페이지에서 랭킹 공개를 끄면 순위 목록에 나오지 않아요."
            ),
            .init(
                title: "제4조 (금지 행위)",
                text: "다른 사람의 계정을 쓰거나, 자동 입력 프로그램으로 문제를 풀거나, 대결에서 욕설·비방을 하면 이용이 정지될 수 있어요."
            )
        ]
    )
}
