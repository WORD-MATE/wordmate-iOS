import SwiftUI

struct TeacherSectionTitle: View {
    let title: String
    let detail: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(size: 18, weight: .bold))
                .tracking(-0.36)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 27)
                .accessibilityAddTraits(.isHeader)

            Text(detail)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 19.5)
        }
        .lineLimit(1)
    }
}

struct TeacherTextLink: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 2) {
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.muted)
                Image("TeacherNextIcon").accessibilityHidden(true)
            }
            .frame(height: 19.5)
            .contentShape(Rectangle().inset(by: -8))
        }
        .buttonStyle(.plain)
    }
}
