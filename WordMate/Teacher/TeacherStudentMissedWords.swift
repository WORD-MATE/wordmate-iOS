import SwiftUI

struct TeacherStudentMissedWords: View {
    let words: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("자주 틀린 단어")
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            HStack(spacing: 4) {
                ForEach(words, id: \.self) { word in
                    StudentTag(title: word)
                }
            }
        }
    }
}
