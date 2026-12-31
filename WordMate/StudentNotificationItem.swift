import SwiftUI

struct StudentNotificationItem: Identifiable {
    let id: String
    let title: String
    let message: String
    let time: String
    let icon: String
    let iconSize: CGSize

    static let sampleItems = [
        StudentNotificationItem(
            id: "battle-invitation",
            title: "대결 초대",
            message: "양지우님이 대결방에 초대했어요. 코드 K7Q2MX",
            time: "55분 전",
            icon: "XPBoltIcon",
            iconSize: CGSize(width: 14.291, height: 20.239)
        ),
        StudentNotificationItem(
            id: "daily-sentence",
            title: "오늘의 문장",
            message: "Small habits, repeated every day…",
            time: "11시간 전",
            icon: "XPSunIcon",
            iconSize: CGSize(width: 18.216, height: 18.315)
        ),
        StudentNotificationItem(
            id: "friend-request",
            title: "친구 요청",
            message: "옥물결님이 친구 요청을 보냈어요.",
            time: "2시간 전",
            icon: "AchievementFriendsIcon",
            iconSize: CGSize(width: 21.083, height: 14.392)
        )
    ]
}

struct StudentNotificationRow: View {
    let item: StudentNotificationItem
    let onAction: (String) -> Void

    var body: some View {
        StudentMainNoticeButton(title: item.title, onAction: onAction) {
            HStack(alignment: .top, spacing: 14) {
                Image(item.icon)
                    .resizable()
                    .frame(width: item.iconSize.width, height: item.iconSize.height)
                    .frame(width: 40, height: 40)
                    .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 5) {
                        Text(item.title)
                            .font(.system(size: 15, weight: .bold))
                            .foregroundStyle(StudentPalette.ink)

                        Circle()
                            .fill(Color(red: 240 / 255, green: 62 / 255, blue: 62 / 255))
                            .frame(width: 6, height: 6)
                            .accessibilityHidden(true)

                        Spacer(minLength: 5)

                        Text("읽음")
                            .font(.system(size: 12, weight: .semibold))
                            .tracking(-0.15)
                            .foregroundStyle(StudentPalette.muted)
                            .frame(height: 22.5, alignment: .top)
                    }
                    .frame(height: 22.5)

                    Text(item.message)
                        .font(.system(size: 14))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.description)
                        .frame(height: 21)

                    Text(item.time)
                        .font(.system(size: 12))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.muted)
                        .frame(height: 18)
                }
                .lineLimit(1)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 12)
            .contentShape(Rectangle())
        }
        .accessibilityHint("선택한 알림 기능은 아직 연결되지 않았습니다.")
    }
}
