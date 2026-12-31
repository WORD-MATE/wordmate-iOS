import SwiftUI

struct StudentTopBar: View {
    let title: String
    var titleFont = Font.system(size: 17, weight: .bold)
    var onBack: (() -> Void)?
    var onNotification: (() -> Void)?

    var body: some View {
        HStack(spacing: 4) {
            if let onBack {
                Button(action: onBack) {
                    Image("WordPackDetailBackIcon")
                        .resizable()
                        .frame(width: 22, height: 22)
                        .frame(width: 40, height: 40)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .padding(.leading, -8)
                .accessibilityLabel("뒤로")
            }

            Text(title)
                .font(titleFont)
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.ink)
                .lineLimit(1)
                .accessibilityAddTraits(.isHeader)

            Spacer(minLength: 0)

            if let onNotification {
                Button(action: onNotification) {
                    StudentNotificationBell()
                }
                .buttonStyle(.plain)
                .accessibilityLabel("알림")
                .accessibilityHint("알림 기능 안내를 표시합니다.")
            }
        }
        .padding(.horizontal, 20)
        .frame(height: 56)
        .background(Color.white)
    }
}
