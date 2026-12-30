import SwiftUI

struct AnnouncementBody: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 16, weight: .regular))
            .tracking(-0.15)
            .lineSpacing(9.7)
            .foregroundStyle(StudentPalette.description)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.vertical, 4.85)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
