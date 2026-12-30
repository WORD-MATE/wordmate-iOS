import SwiftUI

struct StudentMyActivityView: View {
    @State private var notice: String?
    @State private var showsFriends = false
    @State private var showsAchievements = false
    @State private var showsXPHistory = false

    var body: some View {
        StudentMySubpage(title: "활동", notice: $notice) {
            StudentMenuLink(title: "친구", icon: .init(name: "MenuFriendsIcon", x: 0.458, y: 3.802), value: "받은 요청 2") {
                showsFriends = true
            }
            StudentMenuLink(title: "업적", icon: .init(name: "MenuStarIcon"), value: "6/11") {
                showsAchievements = true
            }
            StudentMenuLink(title: "XP 적립 내역", icon: .init(name: "MenuBoltIcon"), showsDivider: false) {
                showsXPHistory = true
            }
        }
        .fullScreenCover(isPresented: $showsXPHistory) {
            StudentXPHistoryView()
        }
        .fullScreenCover(isPresented: $showsAchievements) {
            StudentAchievementsView()
        }
        .fullScreenCover(isPresented: $showsFriends) {
            StudentFriendsView()
        }
    }
}

#Preview("활동 · 830:18139") {
    StudentMyActivityView()
}
