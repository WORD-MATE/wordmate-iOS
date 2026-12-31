import SwiftUI

struct StudentReportSheet: View {
    @State private var selectedReason: String?
    @State private var detail: String

    let title: String
    let reasons: [String]
    let onSubmit: () -> Void
    let onCancel: () -> Void

    init(
        title: String,
        reasons: [String],
        initialReason: String? = nil,
        initialDetail: String = "",
        onSubmit: @escaping () -> Void,
        onCancel: @escaping () -> Void
    ) {
        _selectedReason = State(initialValue: initialReason)
        _detail = State(initialValue: initialDetail)
        self.title = title
        self.reasons = reasons
        self.onSubmit = onSubmit
        self.onCancel = onCancel
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StudentSheetTitle(title)

            VStack(alignment: .leading, spacing: 0) {
                Text("신고 사유를 골라 주세요.")
                    .frame(height: 22.5)
                Text("신고한 사람은 상대에게 알려지지 않아요.")
                    .frame(height: 22.5)
            }
            .font(.system(size: 15, weight: .regular))
            .tracking(-0.15)
            .foregroundStyle(Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255))
            .padding(.top, 6)

            VStack(spacing: 6) {
                ForEach(reasons, id: \.self) { reason in
                    StudentReportReasonRow(title: reason, isSelected: selectedReason == reason) {
                        selectedReason = reason
                    }
                }
            }
            .padding(.top, 12)

            StudentReportDetailField(text: $detail)
                .padding(.top, 12)

            VStack(spacing: 8) {
                Button(action: onSubmit) {
                    StudentSheetActionLabel("신고하기", style: .destructive)
                        .compositingGroup()
                        .opacity(selectedReason == nil ? 0.35 : 1)
                }
                .allowsHitTesting(selectedReason != nil)
                .accessibilityHint(selectedReason == nil ? "신고 사유를 고르면 사용할 수 있습니다." : "선택한 사유로 신고합니다.")

                Button(action: onCancel) {
                    StudentSheetActionLabel("취소", style: .secondary)
                }
            }
            .buttonStyle(.plain)
            .padding(.top, 24)
        }
        .studentSheetSurface()
    }
}

#Preview("단어팩 신고") {
    StudentReportSheet(
        title: "'수능 필수 영단어 Day 12' 단어팩을 신고할까요?",
        reasons: WordPackReportReason.allCases.map(\.title),
        onSubmit: { },
        onCancel: { }
    )
}
