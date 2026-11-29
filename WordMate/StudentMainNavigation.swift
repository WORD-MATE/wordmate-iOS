import SwiftUI

struct StudentMainBottomBar: View {
    let onAction: (String) -> Void

    var body: some View {
        HStack(spacing: 0) {
            tabItem("홈", systemIcon: "house.fill", selected: true)
            tabItem("단어팩", asset: "WordPackTabIcon", selected: false)
            tabItem("대결", asset: "DuelTabIcon", selected: false)
            tabItem("랭킹", systemIcon: "trophy.fill", selected: false)
            tabItem("마이", systemIcon: "person.fill", selected: false)
        }
        .frame(height: 64)
        .background(.white)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color(red: 229 / 255, green: 231 / 255, blue: 234 / 255))
                .frame(height: 1)
        }
    }

    private func tabItem(_ title: String, asset: String, selected: Bool) -> some View {
        tabItem(title, selected: selected) {
            Image(asset)
                .resizable()
                .renderingMode(.template)
        }
    }

    private func tabItem(_ title: String, systemIcon: String, selected: Bool) -> some View {
        tabItem(title, selected: selected) {
            Image(systemName: systemIcon)
                .font(.system(size: 18, weight: selected ? .semibold : .regular))
        }
    }

    private func tabItem<Icon: View>(_ title: String, selected: Bool, @ViewBuilder icon: () -> Icon) -> some View {
        StudentMainNoticeButton(title: title, onAction: onAction) {
            VStack(spacing: 4) {
                icon()
                    .foregroundStyle(selected ? StudentMainPalette.ink : StudentMainPalette.muted)
                    .frame(width: 23, height: 23)
                    .accessibilityHidden(true)
                Text(title)
                    .font(.system(size: 10, weight: selected ? .bold : .regular))
                    .foregroundStyle(selected ? Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255) : StudentMainPalette.muted)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(Rectangle())
        }
    }
}

struct StudentMainNoticeButton<Label: View>: View {
    let title: String
    let onAction: (String) -> Void
    @ViewBuilder let label: Label

    var body: some View {
        Button {
            onAction(title)
        } label: {
            label
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityHint("아직 연결되지 않은 기능에 대한 안내를 표시합니다.")
    }
}
