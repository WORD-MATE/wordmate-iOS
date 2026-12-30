import SwiftUI

struct StudentFriendsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var query = ""
    @State private var tab: String
    @State private var notice: String?
    @State private var showsProfile = false
    @State private var showsBlockedProfile = false

    static let tabs = ["친구 5", "받은 요청 2", "보낸 요청 1", "차단 1"]

    init(initialTab: Int = 0) {
        _tab = State(initialValue: Self.tabs[initialTab])
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "친구", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    FriendSearchPanel(query: $query)

                    StudentSegmentedTabs(options: Self.tabs, selection: $tab)
                        .padding(.top, 24)

                    VStack(alignment: .leading, spacing: 0) { tabContent }
                        .padding(.horizontal, 17)
                        .padding(.vertical, 5)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
                        .padding(.top, 16)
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
        .fullScreenCover(isPresented: $showsProfile) {
            StudentFriendProfileView()
        }
        .fullScreenCover(isPresented: $showsBlockedProfile) {
            StudentFriendProfileView(isBlocked: true)
        }
    }

    @ViewBuilder
    private var tabContent: some View {
        switch tab {
        case Self.tabs[1]:
            ReceivedRequestList(onSelect: { showsProfile = true }, onAction: { notice = $0 })
        case Self.tabs[2]:
            SentRequestList(onSelect: { showsProfile = true }, onCancel: { notice = "요청 취소" })
        case Self.tabs[3]:
            BlockedFriendList(onSelect: { showsBlockedProfile = true }, onUnblock: { notice = "차단 해제" })
        default:
            FriendList(friends: Friend.friends, onSelect: { _ in showsProfile = true }) { _ in
                FriendActionButton(title: "친구", icon: "FriendCheckIcon") { notice = "친구 끊기" }
            }
        }
    }
}

#Preview("친구 · 634:8593") {
    StudentFriendsView()
}

#Preview("받은 요청 · 634:8728") {
    StudentFriendsView(initialTab: 1)
}

#Preview("보낸 요청 · 634:8823") {
    StudentFriendsView(initialTab: 2)
}

#Preview("차단 · 634:8899") {
    StudentFriendsView(initialTab: 3)
}
