import SwiftUI

private enum ConsentKind: String, CaseIterable, Identifiable {
    case service = "서비스 이용약관"
    case privacy = "개인정보 수집·이용 동의"
    case marketing = "마케팅 정보 수신"

    var id: Self { self }
    var isRequired: Bool { self != .marketing }
}

struct SignupConsentView: View {
    @Environment(\.dismiss) private var dismiss
    @ScaledMetric(relativeTo: .title2) private var headingSize = 26.0
    @ScaledMetric(relativeTo: .body) private var rowTextSize = 16.0
    @State private var selectedConsents: Set<ConsentKind>
    @State private var showsNextStepNotice = false

    @ScaledMetric(relativeTo: .body) private var termsTextSize = 15.0
    @State private var showsMarketing = false
    @State private var notice: String?

    private let ink = Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
    private let mutedInk = Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255)
    private let lime = Color(red: 182 / 255, green: 224 / 255, blue: 42 / 255)

    init(selectsRequired: Bool = false, selectsAll: Bool = false) {
        let initial = ConsentKind.allCases.filter { selectsAll || (selectsRequired && $0.isRequired) }
        _selectedConsents = State(initialValue: Set(initial))
    }

    private var isAllSelected: Bool {
        selectedConsents.count == ConsentKind.allCases.count
    }

    private var canContinue: Bool {
        ConsentKind.allCases.allSatisfy { !$0.isRequired || selectedConsents.contains($0) }
    }

    var body: some View {
        GeometryReader { geometry in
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
                .accessibilityLabel("뒤로")

                Text("한국님, 환영해요!\n약관에 동의해 주세요")
                    .font(.system(size: headingSize, weight: .heavy))
                    .tracking(-0.78)
                    .lineSpacing(2.8)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, 9.4)
                    .padding(.bottom, 29.4)
                    .accessibilityAddTraits(.isHeader)

                VStack(spacing: 0) {
                    ConsentAllRow(isSelected: isAllSelected, action: toggleAll)

                    VStack(spacing: 0) {
                        ForEach(ConsentKind.allCases) { kind in
                            consentRow(kind)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                }

                if showsNextStepNotice {
                    Text("다음 회원가입 단계는 아직 준비 중입니다.")
                        .font(.footnote)
                        .foregroundStyle(mutedInk)
                        .padding(.top, 12)
                        .accessibilityAddTraits(.updatesFrequently)
                }

                Spacer(minLength: 16)

                Button {
                    showsNextStepNotice = true
                } label: {
                    Text("동의하고 시작하기")
                        .font(.system(size: rowTextSize, weight: .bold))
                        .foregroundStyle(canContinue ? StudentPalette.accentInk : StudentPalette.muted)
                        .frame(maxWidth: .infinity, minHeight: 56)
                        .background(canContinue ? lime : StudentPalette.selected, in: RoundedRectangle(cornerRadius: 6))
                        .contentShape(RoundedRectangle(cornerRadius: 6))
                }
                .buttonStyle(ConsentButtonStyle())
                .disabled(!canContinue)
                .accessibilityHint(canContinue ? "다음 회원가입 단계는 아직 연결되지 않았습니다." : "필수 약관에 모두 동의하면 누를 수 있습니다.")
                .padding(.bottom, 32)
            }
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .frame(minHeight: geometry.size.height)
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .foregroundStyle(ink)
        .background(Color.white.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .preferredColorScheme(.light)
        .studentNotice($notice)
        .fullScreenCover(isPresented: $showsMarketing) {
            MarketingConsentView { selectedConsents.insert(.marketing) }
        }
    }

    private func consentRow(_ kind: ConsentKind) -> some View {
        let isSelected = selectedConsents.contains(kind)
        return HStack(spacing: 0) {
            Button {
                toggle(kind)
            } label: {
                HStack(spacing: 12) {
                    ConsentMark(isSelected: isSelected, color: lime)
                    Text("\(kind.isRequired ? "[필수]" : "[선택]") \(kind.rawValue)")
                        .font(.system(size: termsTextSize, weight: .semibold))
                        .foregroundStyle(ink)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                    Spacer(minLength: 4)
                }
                .padding(.horizontal, 4)
                .frame(maxWidth: .infinity, minHeight: 50.5)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("\(kind.isRequired ? "필수" : "선택") \(kind.rawValue)")
            .accessibilityValue(isSelected ? "동의함" : "동의 안 함")
            .accessibilityHint("두 번 탭하여 동의 여부를 변경합니다.")

            Button {
                if kind == .marketing {
                    showsMarketing = true
                } else {
                    notice = "\(kind.rawValue) 전문"
                }
            } label: {
                Image("SupportChevronIcon")
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("\(kind.rawValue) 전문 보기")
        }
    }

    private func toggleAll() {
        if isAllSelected {
            selectedConsents.removeAll()
        } else {
            selectedConsents = Set(ConsentKind.allCases)
        }
    }

    private func toggle(_ kind: ConsentKind) {
        if selectedConsents.contains(kind) {
            selectedConsents.remove(kind)
        } else {
            selectedConsents.insert(kind)
        }
    }
}

private struct ConsentButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.opacity(configuration.isPressed ? 0.75 : 1)
    }
}

#Preview("회원가입 첫 화면 · 456:5500") {
    SignupConsentView()
}

#Preview("회원가입 필수만 · 456:5589") {
    SignupConsentView(selectsRequired: true)
}

#Preview("전체 동의 · 456:5686") {
    SignupConsentView(selectsAll: true)
}
