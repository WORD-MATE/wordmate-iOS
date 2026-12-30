import SwiftUI

struct TeacherSentenceCard: View {
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("오늘의 문장")
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)

            Text("Small habits, repeated every day, quietly shape who we become.")
                .font(.system(size: 17, weight: .bold))
                .tracking(-0.17)
                .lineSpacing(4.4)
                .foregroundStyle(StudentPalette.ink)
                .fixedSize(horizontal: false, vertical: true)
                .frame(minHeight: 49.3)

            TeacherTextLink(title: "문장 보기", action: action)
        }
        .padding(21)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
