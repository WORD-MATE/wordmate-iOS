import SwiftUI

struct StudentMySettingsView: View {
    @State private var showsInRanking = true
    @State private var displayMode = "라이트"
    @State private var textSize = "보통"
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
        }
    }
}

#Preview("설정 · 830:18177") {
    StudentMySettingsView()
}
