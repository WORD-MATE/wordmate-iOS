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
        }
        .padding(.horizontal, 20)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
    }
}
