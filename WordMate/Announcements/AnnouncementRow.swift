import SwiftUI

struct AnnouncementRow: View {
    let announcement: Announcement
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        if announcement.isPinned {
                            StudentTag(title: "고정", isAccent: true)
                        }

                        Text(announcement.title)
                            .font(.system(size: 15, weight: .bold))
                            .foregroundStyle(announcement.isUnread ? StudentPalette.ink : StudentPalette.description)

                        if announcement.isUnread {
                            Circle()
                                .fill(StudentPalette.lime)
                                .frame(width: 6, height: 6)
                                .accessibilityLabel("읽지 않음")
                        }
                    }
                    .frame(height: 22.5)

                    Text(announcement.date)
                        .font(.system(size: 13, weight: .regular))
                        .foregroundStyle(StudentPalette.muted)
                        .frame(height: 19.5)
                }
                .tracking(-0.15)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)

                Image("SupportChevronIcon").accessibilityHidden(true)
            }
            .frame(height: 74)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }
}
