import SwiftUI

struct MyProfileHeader: View {
    let onEditPhoto: () -> Void

    var body: some View {
        HStack(spacing: 18) {
            Button(action: onEditPhoto) {
                Image("MyPagePersonIcon")
                    .resizable()
                    .frame(width: 45, height: 45)
                    .frame(width: 72, height: 72)
                    .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
                    .overlay(alignment: .topLeading) {
                        Image("MyPageEditIcon")
                            .resizable()
                            .frame(width: 14, height: 14)
                            .frame(width: 22, height: 22)
                            .background(StudentPalette.ink, in: Circle())
                            .padding(2)
                            .background(.white, in: Circle())
                            .offset(x: 50, y: 50)
                    }
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("프로필 사진 바꾸기")

            VStack(alignment: .leading, spacing: 2) {
                Text("한국")
                    .font(.system(size: 24, weight: .heavy))
                    .tracking(-0.72)
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 36)
                    .accessibilityAddTraits(.isHeader)

                Text("2학년 2반 15번")
                    .font(.system(size: 15, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 22.5)

                StudentTag(title: "10월 3주차 주간 동", medal: .bronze)
                    .padding(.top, 6)
            }
            .lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
