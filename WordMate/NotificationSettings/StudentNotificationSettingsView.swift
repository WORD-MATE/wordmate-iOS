import SwiftUI

struct StudentNotificationSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var enabledTopics = Set(NotificationTopic.all.map(\.id))
    @State private var reminderDays: Set<String> = ["월", "화", "수", "목", "금"]
    @State private var notice: String?

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "알림 설정", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(spacing: 32) {
                    SettingsSection(title: "받을 알림") { topics }

                    SettingsSection(title: "학습 리마인더") {
                        ReminderSettings(selectedDays: $reminderDays) { notice = "알림 시간" }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }

    private var topics: some View {
        VStack(spacing: 0) {
            ForEach(NotificationTopic.all) { topic in
                NotificationToggleRow(topic: topic, isOn: enabledTopics.contains(topic.id)) {
                    withAnimation(.easeInOut(duration: 0.18)) { toggle(topic) }
                }

                if topic.id != NotificationTopic.all.last?.id {
                    StudentPalette.border.frame(height: 1)
                }
            }
        }
        .padding(.horizontal, 17)
        .padding(.vertical, 5)
    }

    private func toggle(_ topic: NotificationTopic) {
        if enabledTopics.contains(topic.id) {
            enabledTopics.remove(topic.id)
        } else {
            enabledTopics.insert(topic.id)
        }
    }
}

#Preview("알림 설정 · 635:11428") {
    StudentNotificationSettingsView()
}
