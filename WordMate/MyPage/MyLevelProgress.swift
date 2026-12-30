import SwiftUI

struct MyLevelProgress: View {
    let onShowHistory: () -> Void

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 8) {
                Text("Lv.12")
                    .font(.system(size: 18, weight: .heavy))
                    .tracking(-0.36)
                    .foregroundStyle(StudentPalette.ink)

                StudentTag(title: "실버")

                Spacer(minLength: 12)

                StudentMoreLink(title: "XP 내역", action: onShowHistory)
            }
            .frame(height: 27)

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    StudentPalette.selected
                    StudentPalette.lime
                        .frame(width: geometry.size.width * 0.47)
                }
            }
            .frame(height: 8)
            .clipShape(RoundedRectangle(cornerRadius: 2))
            .accessibilityHidden(true)

            HStack {
                Text("누적 2,340 XP")
                Spacer(minLength: 8)
                Text("다음 레벨까지 160 XP")
            }
            .font(.system(size: 13, weight: .regular))
            .tracking(-0.15)
            .foregroundStyle(StudentPalette.muted)
            .lineLimit(1)
            .frame(height: 19.5)
        }
        .padding(.top, 21)
        .overlay(alignment: .top) {
            StudentPalette.border.frame(height: 1)
        }
    }
}
