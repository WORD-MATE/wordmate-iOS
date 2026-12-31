import SwiftUI

struct StudentLoginView: View {
    @ScaledMetric(relativeTo: .title2) private var sloganSize = 24.0
    @ScaledMetric(relativeTo: .body) private var buttonLabelSize = 16.0

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Image("HomeLogo")
                        .resizable()
                        .frame(width: 121.952, height: 19.11)
                        .frame(height: 56)
                        .accessibilityLabel("워드메이트")
                        .accessibilityAddTraits(.isHeader)

                    Spacer(minLength: 24)
                    Image("LoginMateMark")
                        .accessibilityHidden(true)
                    Spacer(minLength: 24)
                    footer
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
                .frame(minHeight: geometry.size.height)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .foregroundStyle(StudentPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
    }

    private var footer: some View {
        VStack(alignment: .leading, spacing: 20) {
            slogan

            NavigationLink {
                SignupConsentView()
            } label: {
                HStack(spacing: 8) {
                    DataGSMMark()
                        .fill(StudentPalette.ink, style: FillStyle(eoFill: true))
                        .frame(width: 16, height: 16)
                        .accessibilityHidden(true)

                    Text("DataGSM으로 로그인")
                        .font(.system(size: buttonLabelSize, weight: .bold))
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal, 20)
                .frame(maxWidth: .infinity, minHeight: 56)
                .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
                .contentShape(RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
            .accessibilityHint("약관 동의 화면으로 이동합니다.")
        }
    }

    private var slogan: some View {
        ViewThatFits(in: .horizontal) {
            VStack(alignment: .leading, spacing: 0) {
                Text("매일 10분,")
                    .frame(height: sloganSize * 1.28)
                HStack(spacing: 0) {
                    Text("단어로 ")
                    Text("겨루고")
                        .background(alignment: .bottom) {
                            Rectangle()
                                .fill(StudentPalette.lime)
                                .frame(height: sloganSize * 0.48)
                        }
                    Text(" 성장하기")
                }
                .frame(height: sloganSize * 1.28)
            }
            .fixedSize(horizontal: true, vertical: false)

            Text("매일 10분,\n단어로 겨루고 성장하기")
                .fixedSize(horizontal: false, vertical: true)
        }
        .font(.system(size: sloganSize, weight: .heavy))
        .tracking(-0.96)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("매일 10분, 단어로 겨루고 성장하기")
    }
}

private struct DataGSMMark: Shape {
    func path(in rect: CGRect) -> Path {
        let scale = CGAffineTransform(scaleX: rect.width / 16, y: rect.height / 16)
        var mark = Path()
        mark.addLines([
            CGPoint(x: 0, y: 0),
            CGPoint(x: 9, y: 0), CGPoint(x: 9, y: 2), CGPoint(x: 12, y: 2),
            CGPoint(x: 12, y: 4), CGPoint(x: 14, y: 4), CGPoint(x: 14, y: 6),
            CGPoint(x: 16, y: 6), CGPoint(x: 16, y: 11), CGPoint(x: 14, y: 11),
            CGPoint(x: 14, y: 13), CGPoint(x: 12, y: 13), CGPoint(x: 12, y: 15),
            CGPoint(x: 9, y: 15), CGPoint(x: 9, y: 16), CGPoint(x: 0, y: 16)
        ])
        mark.closeSubpath()
        mark.addLines([
            CGPoint(x: 4, y: 3),
            CGPoint(x: 9, y: 3), CGPoint(x: 9, y: 5), CGPoint(x: 11, y: 5),
            CGPoint(x: 11, y: 11), CGPoint(x: 9, y: 11), CGPoint(x: 9, y: 13),
            CGPoint(x: 4, y: 13)
        ])
        mark.closeSubpath()
        return mark.applying(scale)
    }
}
