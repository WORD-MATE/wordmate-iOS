import SwiftUI

struct MarketingConsentView: View {
    @Environment(\.dismiss) private var dismiss

    let onAgree: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button(action: { dismiss() }) {
                Image("WordPackDetailBackIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .padding(.leading, -8)
            .padding(.top, 12)
            .accessibilityLabel("닫기")

            Text("마케팅 정보 수신 동의")
                .font(.system(size: 26, weight: .heavy))
                .tracking(-0.78)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 34)
                .padding(.top, 8)
                .accessibilityAddTraits(.isHeader)

            ScrollView {
                MarketingConsentSections()
                    .padding(.top, 24)
            }
            .scrollIndicators(.hidden)

            Button {
                onAgree()
                dismiss()
            } label: {
                Text("동의하기")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(StudentPalette.accentInk)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 6))
                    .contentShape(RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
            .padding(.top, 24)
            .padding(.bottom, 32)
        }
        .padding(.horizontal, 20)
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
    }
}

#Preview("자세히 보기 · 456:5791") {
    MarketingConsentView { }
}
