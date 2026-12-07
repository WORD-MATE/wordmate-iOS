import Foundation

struct WordPackEntry: Identifiable, Equatable {
    let id: String
    let english: String
    let meanings: [String]

    var meaningSummary: String {
        meanings.joined(separator: ", ")
    }
}
