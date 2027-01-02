import SwiftUI

struct StudentMainMoreLink: View {
    let title: String
    let onAction: (String) -> Void

    var body: some View {
        StudentMainNoticeButton(title: title, onAction: onAction) {
            HStack(spacing: 2) {
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.muted)
                Image("TeacherNextIcon")
                    .resizable()
                    .frame(width: 16, height: 16)
            }
            .frame(height: 19.5)
            .contentShape(Rectangle().inset(by: -12))
        }
    }
}
