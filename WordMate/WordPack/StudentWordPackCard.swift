import SwiftUI

struct StudentWordPackCard: View {
    let wordCount: Int
    let title: String
    let description: String
    let progress: Double
    var status: String?
    var highlightsStatus = false

    private var percent: Int {
        Int((progress * 100).rounded())
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 4) {
                badge("\(wordCount)단어", color: StudentPalette.description)
                if let status {
                    badge(
                        status,
                        color: highlightsStatus ? StudentPalette.accentInk : StudentPalette.ink,
                        background: highlightsStatus ? StudentPalette.lime : StudentPalette.selected
                    )
                }
            }

            Text(title)
                .font(.system(size: 16, weight: .heavy))
                .tracking(-0.32)
                .foregroundStyle(StudentPalette.ink)
                .minimumScaleFactor(0.85)
                .frame(height: 24)
                .padding(.top, 4)

            Text(description)
                .font(.system(size: 13))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .minimumScaleFactor(0.85)
                .frame(height: 19.5)

            HStack(spacing: 10) {
                Capsule()
                    .fill(StudentPalette.selected)
                    .overlay(alignment: .leading) {
                        GeometryReader { proxy in
                            Capsule()
                                .fill(StudentPalette.lime)
                                .frame(width: proxy.size.width * progress)
                        }
                    }
                    .frame(height: 4)

                Text("\(percent)%")
                    .font(.system(size: 12))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.muted)
            }
            .frame(height: 18)
            .padding(.top, 8)
        }
        .lineLimit(1)
        .padding(17)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        .contentShape(RoundedRectangle(cornerRadius: 8))
    }

    private func badge(_ title: String, color: Color, background: Color = StudentPalette.selected) -> some View {
        Text(title)
            .font(.system(size: 12, weight: .semibold))
            .tracking(-0.15)
            .foregroundStyle(color)
            .padding(.horizontal, 7)
            .frame(height: 22)
            .background(background, in: RoundedRectangle(cornerRadius: 2))
            .fixedSize()
    }
}

#Preview {
    VStack(spacing: 12) {
        StudentWordPackCard(wordCount: 24, title: "수능 필수 영단어 Day 12", description: "고2 수준 핵심 어휘 24개", progress: 0.58)
        StudentWordPackCard(wordCount: 32, title: "교과서 2학년 3단원", description: "Lesson 3. The Power of Habits", progress: 1, status: "완료")
        StudentWordPackCard(wordCount: 18, title: "중간고사 대비", description: "수행평가 전에 다시 볼 것", progress: 0.61, status: "공유 중", highlightsStatus: true)
    }
    .padding(20)
}
