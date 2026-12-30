import SwiftUI

struct TeacherGreeting: View {
    let onCreateBattle: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 6) {
                Text("11월 8일 토요일")
                    .font(.system(size: 13, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.muted)
                    .frame(height: 19.5)

                Text("한국 선생님, 안녕하세요")
                    .font(.system(size: 24, weight: .heavy))
                    .tracking(-0.72)
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 31.2)
                    .accessibilityAddTraits(.isHeader)

                Text("오늘 담당 반 학생 36명 중 \(Text("4명").fontWeight(.bold).foregroundStyle(StudentPalette.ink))이 학습했어요")
                    .font(.system(size: 15, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 22.5)
            }
            .lineLimit(1)

            Button(action: onCreateBattle) {
                HStack(spacing: 8) {
                    Image("TeacherDuelIcon").accessibilityHidden(true)
                    Text("교사용 대결방 만들기")
                        .font(.system(size: 15, weight: .bold))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.accentInk)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 6))
                .contentShape(RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
        }
    }
}
