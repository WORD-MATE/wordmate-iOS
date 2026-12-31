import SwiftUI

struct StudentMainHero: View {
    let onAction: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 0) {
                Text("한국님, 오늘도")
                    .frame(height: 31.2)
                HStack(spacing: 0) {
                    Text("단어 ")
                    Text("10개")
                        .background(alignment: .bottom) {
                            Rectangle()
                                .fill(.white.opacity(0.65))
                                .frame(height: 12)
                        }
                    Text("만 해볼까요?")
                }
                .frame(height: 31.2)
            }
            .font(.system(size: 24, weight: .heavy))
            .tracking(-0.84)
            .foregroundStyle(StudentPalette.accentInk)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("한국님, 오늘도 단어 10개만 해볼까요?")
            .accessibilityAddTraits(.isHeader)

            HStack(spacing: 8) {
                StudentMainNoticeButton(title: "학습하기", onAction: onAction) {
                    HStack(spacing: 8) {
                        Text("학습하기")
                        Image("BattleQuickChevronIcon")
                            .renderingMode(.template)
                            .resizable()
                            .frame(width: 18, height: 18)
                    }
                    .foregroundStyle(.white)
                    .modifier(StudentMainHeroButtonStyle(background: StudentPalette.accentInk))
                }
                StudentMainNoticeButton(title: "대결하기", onAction: onAction) {
                    Text("대결하기")
                        .foregroundStyle(StudentPalette.accentInk)
                        .modifier(StudentMainHeroButtonStyle(background: .white.opacity(0.5)))
                }
            }
        }
        .padding(.horizontal, 21)
        .padding(.vertical, 25)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(gradient, in: RoundedRectangle(cornerRadius: 8))
    }

    private var gradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: StudentPalette.lime, location: 0.0849),
                .init(color: Color(red: 94 / 255, green: 230 / 255, blue: 196 / 255), location: 0.9151)
            ],
            startPoint: UnitPoint(x: 0.109, y: -0.234),
            endPoint: UnitPoint(x: 0.891, y: 1.234)
        )
    }
}

private struct StudentMainHeroButtonStyle: ViewModifier {
    let background: Color

    func body(content: Content) -> some View {
        content
            .font(.system(size: 15, weight: .bold))
            .tracking(-0.15)
            .frame(maxWidth: .infinity)
            .frame(height: 48)
            .background(background, in: RoundedRectangle(cornerRadius: 6))
    }
}

#Preview {
    StudentMainHero(onAction: { _ in })
        .padding(20)
}
