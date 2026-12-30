import SwiftUI

struct DailyQuizCard: View {
    let onStart: () -> Void
    let onSave: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("오늘의 퀴즈")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 24)
                .accessibilityAddTraits(.isHeader)

            Text("빈칸 채우기 · 뜻 맞추기 · 질문형 3문제 · +10 XP")
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(StudentPalette.description)
                .lineLimit(1)
                .frame(height: 19.5)

            Button(action: onStart) {
                Text("퀴즈 풀고 XP 받기")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(StudentPalette.accentInk)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 6))
                    .contentShape(RoundedRectangle(cornerRadius: 6))
            }

            Button(action: onSave) {
                HStack(spacing: 8) {
                    Image("DailyAddIcon").accessibilityHidden(true)
                    Text("핵심 어휘 내 단어팩에 저장")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(StudentPalette.description)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 36)
                .contentShape(Rectangle())
            }
        }
        .buttonStyle(.plain)
        .tracking(-0.15)
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}
