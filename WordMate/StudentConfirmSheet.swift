import SwiftUI

struct StudentConfirmSheet: View {
    let title: String
    let messages: [String]
    let confirmTitle: String
    var confirmStyle: StudentSheetActionLabel.Style = .destructive
    var cancelStyle: StudentSheetActionLabel.Style = .secondary
    var wrapsMessages = false
    let onConfirm: () -> Void
    let onCancel: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                ForEach(title.components(separatedBy: "\n"), id: \.self) { line in
                    StudentSheetTitle(line)
                }
            }
            .accessibilityElement(children: .combine)

            messageContent
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255))
                .padding(.top, 6)

            VStack(spacing: 8) {
                Button(action: onConfirm) {
                    StudentSheetActionLabel(confirmTitle, style: confirmStyle)
                }

                Button(action: onCancel) {
                    StudentSheetActionLabel("취소", style: cancelStyle)
                }
            }
            .buttonStyle(.plain)
            .padding(.top, 24)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .studentSheetSurface()
    }

    @ViewBuilder
    private var messageContent: some View {
        if wrapsMessages {
            Text(messages.joined(separator: "\n"))
                .lineSpacing(4.6)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.vertical, 2.3)
        } else {
            VStack(alignment: .leading, spacing: 0) {
                ForEach(messages, id: \.self) { message in
                    Text(message)
                        .frame(height: 22.5)
                }
            }
            .lineLimit(1)
            .minimumScaleFactor(0.8)
        }
    }
}

#Preview("단어팩 삭제") {
    StudentConfirmSheet(
        title: "'중간고사 대비'을 삭제할까요?",
        messages: ["단어 24개가 함께 삭제되고 복구할 수 없어요.", "공유 중이었다면 공유 링크도 더는 열리지 않아요."],
        confirmTitle: "삭제",
        onConfirm: { },
        onCancel: { }
    )
}
