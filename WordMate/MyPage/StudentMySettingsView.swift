import SwiftUI

struct StudentMySettingsView: View {
    @State private var showsInRanking = true
    @State private var displayMode = "라이트"
    @State private var textSize = "보통"
    @State private var playsSound = true
    @State private var vibrates = true
    @State private var showsNotificationSettings = false
    @State private var notice: String?

    var body: some View {
        StudentMySubpage(title: "설정", notice: $notice) {
            StudentMenuToggle(title: "랭킹 공개", subtitle: "끄면 순위 목록에 나오지 않아요", isOn: $showsInRanking) {
                StudentMenuIcon(name: "MenuTrophyIcon")
            }

            StudentMenuRow(title: "화면 모드") {
                StudentMenuIcon(name: "MenuMoonIcon")
            } trailing: {
                StudentSegmentedTabs(options: ["라이트", "다크", "시스템"], selection: $displayMode)
            }

            StudentMenuRow(title: "글자 크기") {
                StudentMenuIcon(name: "MenuTextIcon")
            } trailing: {
                StudentSegmentedTabs(options: ["작게", "보통", "크게"], selection: $textSize)
            }

            StudentMenuLink(title: "알림 설정", icon: .init(name: "MenuBellIcon"), value: "리마인더 20:00") {
                showsNotificationSettings = true
            }

            StudentMenuToggle(title: "효과음", subtitle: "대결 중 정답·오답 소리", isOn: $playsSound) {
                ZStack {
                    StudentMenuIcon(name: "MenuSpeakerIcon", x: 0.715, y: 2.286)
                    StudentMenuIcon(name: "MenuSoundWaveIcon", x: 15.372, y: 5.089)
                }
            }

            StudentMenuToggle(title: "진동", subtitle: "대결 중 정답·오답 진동", isOn: $vibrates) {
                StudentMenuIcon(name: "MenuPhoneIcon", x: 3.656, y: 1.819)
            }

            StudentMenuRow(title: "앱 버전", subtitle: "1.4.0 · 최신 버전이에요", showsDivider: false) {
                StudentMenuIcon(name: "MenuInfoIcon")
            } trailing: {
                EmptyView()
            }
        }
        .fullScreenCover(isPresented: $showsNotificationSettings) {
            StudentNotificationSettingsView()
        }
    }
}

#Preview("설정 · 830:18177") {
    StudentMySettingsView()
}
