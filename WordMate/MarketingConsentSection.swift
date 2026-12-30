struct MarketingConsentSection: Identifiable {
    let title: String
    let text: String

    var id: String { title }

    static let all: [MarketingConsentSection] = [
        .init(title: "수신 내용", text: "새 단어팩 출시, 학교 단어 대회, 이벤트 소식"),
        .init(title: "수신 방법", text: "앱 푸시 알림, 학교 이메일"),
        .init(title: "철회", text: "동의하지 않아도 서비스 이용에는 제한이 없으며, 마이 > 알림 설정에서 언제든 끌 수 있습니다.")
    ]
}
