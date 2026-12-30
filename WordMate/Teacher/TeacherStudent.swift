struct TeacherStudent: Identifiable {
    enum Filter: String, CaseIterable {
        case all = "전체"
        case absent = "미참여"
        case lowAccuracy = "정답률 70% 미만"

        var count: Int {
            switch self {
            case .all: 18
            case .absent: 4
            case .lowAccuracy: 2
            }
        }
    }

    let order: Int
    let name: String
    let number: String
    let accuracy: Int?
    let lastStudied: String

    var id: String { number }

    func matches(_ filter: Filter) -> Bool {
        switch filter {
        case .all: true
        case .absent: accuracy == nil
        case .lowAccuracy: accuracy.map { $0 < 70 } ?? false
        }
    }

    func matches(query: String) -> Bool {
        query.isEmpty || name.contains(query) || number.contains(query)
    }

    static let samples: [TeacherStudent] = [
        .init(order: 1, name: "한국", number: "1301", accuracy: 76, lastStudied: "어제"),
        .init(order: 2, name: "한국", number: "1302", accuracy: nil, lastStudied: "10일 전")
    ]
}
