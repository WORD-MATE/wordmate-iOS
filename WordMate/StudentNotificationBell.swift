import SwiftUI

struct StudentNotificationBell: View {
    var body: some View {
        Image("WordPackDetailBellIcon")
            .resizable()
            .frame(width: 22, height: 22)
            .frame(width: 40, height: 40)
            .overlay(alignment: .topLeading) {
                Circle()
                    .fill(Color(red: 240 / 255, green: 62 / 255, blue: 62 / 255))
                    .frame(width: 8, height: 8)
                    .background {
                        Circle()
                            .fill(.white)
                            .frame(width: 12, height: 12)
                    }
                    .offset(x: 23, y: 8)
            }
            .contentShape(Rectangle())
    }
}
