import SwiftUI

struct DailyWordCard: View {
    let number: Int
    let word: DailyWord
    let onListen: () -> Void
    let onFavorite: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 0) {
                Text(String(format: "%02d", number))
                    .font(.system(size: 13, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.muted)

                Spacer(minLength: 8)

                Button(action: onListen) {
                    ZStack(alignment: .topLeading) {
                        Image("QuizQuestionSpeakerBody")
                            .resizable()
                            .frame(width: 12.033, height: 15.83)
                            .offset(x: 0.65, y: 2.078)
                        Image("QuizQuestionSpeakerWave")
                            .resizable()
                            .frame(width: 5.383, height: 10.833)
                            .offset(x: 13.975, y: 4.627)
                    }
                    .frame(width: 20, height: 20, alignment: .topLeading)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
                }
                .accessibilityLabel("\(word.word) 발음 듣기")

                Button(action: onFavorite) {
                    Image("DailyFavoriteIcon")
                        .frame(width: 40, height: 40)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel("\(word.word) 즐겨찾기")
            }
            .buttonStyle(.plain)
            .padding(.trailing, -8)
            .frame(height: 40)
            .padding(.bottom, 8)

            Text(word.word)
                .font(.system(size: 36, weight: .heavy))
                .tracking(-1.08)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 41.4)

            Text(word.meaning)
                .font(.system(size: 18, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 27)

            Text(word.example ?? " ")
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 22.5)
                .padding(.top, 16)
        }
        .lineLimit(1)
        .padding(.horizontal, 24)
        .padding(.top, 20)
        .padding(.bottom, 24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
