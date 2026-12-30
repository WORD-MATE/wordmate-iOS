import SwiftUI

struct TeacherDashboardControls: View {
    @Binding var className: String
    @Binding var period: String
    let onCreateBattle: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            StudentFilterChips(options: TeacherClass.assigned.map(\.name), selection: $className)

            HStack(spacing: 8) {
                StudentSegmentedTabs(options: ["주간", "월간"], selection: $period)

                FriendActionButton(
                    title: "대결방 만들기",
                    icon: "TeacherDuelSmallIcon",
                    isAccent: true,
                    action: onCreateBattle
                )
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
