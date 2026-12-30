struct InquiryDraft {
    static let minimumBodyLength = 10
    static let maximumBodyLength = 1000

    var category: String?
    var title = ""
    var body = "" {
        didSet {
            if body.count > Self.maximumBodyLength {
                body = String(body.prefix(Self.maximumBodyLength))
            }
        }
    }
}
