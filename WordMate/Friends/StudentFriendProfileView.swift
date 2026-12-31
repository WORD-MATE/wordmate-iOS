import SwiftUI

struct StudentFriendProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?
    @State private var showsBlockSheet: Bool
    @State private var isBlocked: Bool

    init(showsBlockSheet: Bool = false, isBlocked: Bool = false) {
        _isBlocked = State(initialValue: isBlocked)
        _showsBlockSheet = State(initialValue: showsBlockSheet)
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "프로필", onBack: { dismiss() }, onNotification: { notice = "알림" })

            ScrollView {
                content
                    .padding(.horizontal, 20)
                    .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            StudentMainBottomBar(onAction: { notice = $0 }, selectedTab: "")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentBottomSheetOverlay(isPresented: showsBlockSheet) {
            FriendBlockSheet(
                name: "한국",
                onBlock: {
                    showsBlockSheet = false
                    isBlocked = true
                },
                onCancel: { showsBlockSheet = false }
            )
        }
        .studentNotice($notice)
    }

    @ViewBuilder
    private var content: some View {
        if isBlocked {
            blockedContent
        } else {
            friendContent
        }
    }

    private var blockedContent: some View {
        VStack(spacing: 32) {
            BlockedProfileCard(
                onUnblock: { isBlocked = false },
                onReport: { notice = "신고" }
            )

            BlockedProfileMessage()
        }
    }

    private var friendContent: some View {
        VStack(spacing: 0) {
            FriendProfileCard(
                onUnfriend: { notice = "친구 끊기" },
                onBlock: { showsBlockSheet = true },
                onReport: { notice = "신고" }
            )

            FriendAchievements()
                .padding(.top, 32)

            FriendWeeklyRanking()
                .padding(.top, 24)
        }
    }
}

#Preview("프로필 조회 · 634:8977") {
    StudentFriendProfileView()
}

#Preview("차단 시트 · 634:9159") {
    StudentFriendProfileView(showsBlockSheet: true)
}

#Preview("차단 후 · 634:9352") {
    StudentFriendProfileView(isBlocked: true)
}
