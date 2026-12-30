import Foundation


struct InquiryDraft {
    static let categories = ["계정", "학습", "대결·랭킹", "오류 신고", "기타"]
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

    var canSend: Bool {
        category != nil
            && !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && body.trimmingCharacters(in: .whitespacesAndNewlines).count >= Self.minimumBodyLength
    }
}
