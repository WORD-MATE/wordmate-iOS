import SwiftUI

struct TeacherBottomBar: View {
    let selectedTab: String
    let onSelect: (String) -> Void

    var body: some View {
        HStack(spacing: 0) {
            tab("홈", icon: "HomeTabIcon", size: CGSize(width: 23, height: 23))
            tab("단어팩", icon: "WordPackTabIcon", size: CGSize(width: 21.083, height: 16.917), offset: 0.48)
            tab("학급", icon: "TeacherClassTabIcon", size: CGSize(width: 22.042, height: 15.052))
            tab("마이", icon: "MyPageTabIcon", size: CGSize(width: 23, height: 23))
        }
        .frame(height: 64)
        .background(Color.white)
        .overlay(alignment: .top) {
            StudentPalette.border.frame(height: 1)
        }
    }

    private func tab(_ title: String, icon: String, size: CGSize, offset: CGFloat = 0) -> some View {
        let isSelected = title == selectedTab

        return Button { onSelect(title) } label: {
            VStack(spacing: 3) {
                Image(icon)
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: size.width, height: size.height)
                    .offset(y: offset)
                    .frame(width: 23, height: 23)
                    .accessibilityHidden(true)

                Text(title)
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(-0.15)
                    .frame(height: 16.5)
            }
            .foregroundStyle(isSelected ? StudentPalette.ink : StudentPalette.muted)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
