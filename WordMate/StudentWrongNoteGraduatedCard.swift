import SwiftUI

struct StudentWrongNoteGraduatedCard: View {
    let category: String
    let word: String
    let meaning: String
    let wrongCount: Int
    let graduatedDate: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 4) {
                Text(category)
                    .font(.system(size: 12, weight: .semibold))
                    .tracking(-0.15)
                    .lineLimit(1)
                    .minimumScaleFactor(0.76)
                    .foregroundStyle(Self.secondaryText)
                    .padding(.horizontal, 7)
                    .frame(height: 22)
                    .background(Self.badge, in: RoundedRectangle(cornerRadius: 2))

                Spacer(minLength: 0)

                HStack(spacing: 4) {
                    Image("WrongNoteGraduatedMarkIcon")
                        .resizable()
                        .frame(width: 13.471, height: 11.893)
                        .frame(width: 14, height: 14)
                        .accessibilityHidden(true)
                    Text("졸업")
                        .font(.system(size: 12, weight: .bold))
                        .tracking(-0.15)
                        .foregroundStyle(Self.secondaryText)
                        .fixedSize()
                }
            }
            .padding(.bottom, 4)
            .frame(height: 26)

            Text(word)
                .font(.system(size: 17, weight: .heavy))
                .tracking(-0.34)
                .lineLimit(1)
                .foregroundStyle(Self.ink)
                .frame(height: 25.5)

            Text(meaning)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .lineLimit(1)
                .foregroundStyle(Self.secondaryText)
                .frame(height: 19.5)

            Spacer(minLength: 0)

            VStack(alignment: .leading, spacing: 2) {
                Text("틀린 횟수 \(wrongCount)회")
                    .frame(height: 18)
                Text("\(graduatedDate) 졸업")
                    .frame(height: 18)
            }
            .font(.system(size: 12, weight: .regular))
            .tracking(-0.15)
            .foregroundStyle(Self.muted)
        }
        .padding(15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 169)
        .background(Self.card, in: RoundedRectangle(cornerRadius: 8))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(word), \(meaning), \(category), 틀린 횟수 \(wrongCount)회, \(graduatedDate) 졸업")
    }

    private static let ink = Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
    private static let secondaryText = Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
    private static let muted = Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255)
    private static let card = Color(red: 248 / 255, green: 249 / 255, blue: 250 / 255)
    private static let badge = Color(red: 230 / 255, green: 232 / 255, blue: 235 / 255)
}
