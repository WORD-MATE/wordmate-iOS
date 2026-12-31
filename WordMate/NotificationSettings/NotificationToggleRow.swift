import SwiftUI

struct NotificationToggleRow: View {
    let topic: NotificationTopic
    let isOn: Bool
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(topic.title)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(StudentPalette.ink)
                        .frame(height: 22.5)

                    Text(topic.detail)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(StudentPalette.muted)
                        .frame(height: 18)
                }
                .tracking(-0.15)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)

                StudentSwitch(isOn: isOn)
            }
            .padding(.vertical, 8)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(topic.title)
        .accessibilityHint(topic.detail)
        .accessibilityValue(isOn ? "켬" : "끔")
        .accessibilityAddTraits(.isButton)
    }
}
