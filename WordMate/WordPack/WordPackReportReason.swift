enum WordPackReportReason: String, CaseIterable, Identifiable {
    case inappropriate = "욕설·혐오 등 부적절한 단어나 뜻"
    case incorrect = "틀린 뜻·오타"
    case spam = "광고·도배"
    case other = "기타"

    var id: Self { self }
    var title: String { rawValue }
}
