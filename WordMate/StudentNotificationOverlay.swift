import SwiftUI

struct StudentNotificationOverlay: View {
    let onAction: (String) -> Void

    private let items = StudentNotificationItem.sampleItems

    var body: some View {
        VStack(spacing: 0) {
            header

            VStack(spacing: 0) {
                ForEach(items) { item in
                    StudentNotificationRow(item: item, onAction: onAction)
                }
            }
            .padding(6)
        }
        .padding(1)
        .background(.white, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .strokeBorder(Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255), lineWidth: 1)
        }
        .compositingGroup()
        .shadow(color: .black.opacity(0.35), radius: 20, x: 0, y: 16)
        .accessibilityElement(children: .contain)
    }

    private var header: some View {
        HStack(spacing: 2) {
            HStack(spacing: 6) {
                Text("알림")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .accessibilityAddTraits(.isHeader)

                Text("3")
                    .font(.system(size: 12, weight: .heavy))
                    .foregroundStyle(StudentPalette.accentInk)
                    .frame(width: 20, height: 20)
                    .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 4))
                    .accessibilityLabel("읽지 않은 알림 3개")
            }

            Spacer(minLength: 8)

            StudentMainNoticeButton(title: "모두 읽음", onAction: onAction) {
                Text("모두 읽음")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(StudentPalette.description)
                    .padding(.horizontal, 14)
                    .frame(height: 36)
                    .contentShape(Rectangle())
            }

            StudentMainNoticeButton(title: "알림 설정", onAction: onAction) {
                Image("TeacherGearIcon")
                    .resizable()
                    .frame(width: 18, height: 18)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
        }
        .tracking(-0.15)
        .padding(.leading, 16)
        .padding(.trailing, 8)
        .frame(height: 52)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(StudentPalette.border)
                .frame(height: 1)
        }
    }
}
