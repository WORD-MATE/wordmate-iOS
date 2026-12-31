import Foundation

struct WordPackEntry: Identifiable, Equatable {
    let id: String
    let english: String
    let meanings: [String]

    var meaningSummary: String {
        meanings.joined(separator: ", ")
    }
}

enum WordPackEntryParser {
    static let maximumMeanings = 5

    static func parse(_ text: String) -> [WordPackEntry] {
        text
            .components(separatedBy: .newlines)
            .enumerated()
            .compactMap { lineIndex, line in
                parseLine(line, lineIndex: lineIndex)
            }
    }

    private static func parseLine(_ line: String, lineIndex: Int) -> WordPackEntry? {
        let line = line.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !line.isEmpty else { return nil }

        let delimiter: Character = line.contains("/") ? "/" : ","
        let parts = line.split(separator: delimiter, maxSplits: 1, omittingEmptySubsequences: false)
        guard parts.count == 2 else { return nil }

        let english = parts[0].trimmingCharacters(in: .whitespacesAndNewlines)
        let meanings = parts[1]
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
            .prefix(maximumMeanings)

        guard !english.isEmpty, !meanings.isEmpty else { return nil }
        return WordPackEntry(id: "line-\(lineIndex)", english: english, meanings: Array(meanings))
    }
}
