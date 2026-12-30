import SwiftUI

struct DailySentenceCard: View {
    let onListen: () -> Void

    private let words: [(text: String, suffix: String, isKey: Bool)] = [
        ("Small", "", false), ("habits", ",", true), ("repeated", "", true),
        ("every", "", false), ("day,", "", false), ("quietly", "", false), ("shape", "", true),
        ("who", "", false), ("we", "", false), ("become.", "", false)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            dateRow

            WordFlowLayout(spacing: 6.5) {
                ForEach(Array(words.enumerated()), id: \.offset) { _, word in
                    HStack(spacing: 0) {
                        Text(word.text)
                            .background(alignment: .bottom) {
                                if word.isKey {
                                    Color(red: 200 / 255, green: 240 / 255, blue: 75 / 255)
                                        .opacity(0.45)
                                        .frame(height: 11.8)
                                }
                            }
                        Text(word.suffix)
                    }
                    .font(.system(size: 26, weight: .heavy))
                    .tracking(-0.65)
                    .foregroundStyle(StudentPalette.ink)
                    .lineLimit(1)
                    .fixedSize()
                    .frame(height: 35.1)
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Small habits, repeated every day, quietly shape who we become.")

            Text("매일 반복되는 작은 습관이 우리가 어떤 사람이 될지를 조용히 만들어 간다.")
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .lineSpacing(4.6)
                .foregroundStyle(StudentPalette.description)
                .fixedSize(horizontal: false, vertical: true)
                .frame(minHeight: 45)

            Button(action: onListen) {
                HStack(spacing: 8) {
                    ZStack(alignment: .topLeading) {
                        Image("DailySpeakerIcon").offset(x: 0.52, y: 1.662)
                        Image("DailySoundWaveIcon").offset(x: 11.18, y: 3.701)
                    }
                    .frame(width: 16, height: 16, alignment: .topLeading)
                    .accessibilityHidden(true)

                    Text("문장 듣기")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)
                }
                .padding(.horizontal, 14)
                .frame(height: 36)
                .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 4))
                .contentShape(RoundedRectangle(cornerRadius: 4))
            }
            .buttonStyle(.plain)
            .padding(.top, 4)
        }
        .padding(.horizontal, 22)
        .padding(.vertical, 28)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var dateRow: some View {
        HStack(spacing: 8) {
            Text("11월 8일 토요일")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(StudentPalette.description)

            HStack(spacing: 4) {
                Image("StreakFireIcon")
                    .resizable()
                    .frame(width: 13, height: 13)
                    .accessibilityHidden(true)
                Text("6일 연속")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(StudentPalette.accentInk)
            }
            .padding(.horizontal, 7)
            .frame(height: 22)
            .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 2))
        }
        .tracking(-0.15)
        .lineLimit(1)
    }
}
