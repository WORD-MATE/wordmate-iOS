import SwiftUI

struct AnnouncementHeader: View {
    let announcement: Announcement

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if announcement.isPinned {
                StudentTag(title: "고정", isAccent: true)
            }

            Text(announcement.title)
                .font(.system(size: 24, weight: .heavy))
                .tracking(-0.72)
                .foregroundStyle(StudentPalette.ink)
                .fixedSize(horizontal: false, vertical: true)
                .frame(minHeight: 32.4)
                .accessibilityAddTraits(.isHeader)

            Text(announcement.date)
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 22.5)
        }
        .padding(.bottom, 20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay(alignment: .bottom) {
            StudentPalette.border.frame(height: 1)
        }
    }
}
