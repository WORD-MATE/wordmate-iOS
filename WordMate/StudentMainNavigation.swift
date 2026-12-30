import SwiftUI

struct StudentMainBottomBar: View {
    let onAction: (String) -> Void
    var selectedTab = "홈"

    var body: some View {
        HStack(spacing: 0) {
            tabItem("홈", asset: "HomeTabIcon")
            tabItem("단어팩") {
                Image("WordPackTabIcon")
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: 21.083, height: 16.917)
                    .offset(y: 0.48)
            }
            tabItem("대결", asset: "DuelTabIcon")
            tabItem("랭킹", systemIcon: "trophy.fill")
            tabItem("마이", systemIcon: "person.fill")
        }
        .frame(height: 64)
        .background(.white)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color(red: 229 / 255, green: 231 / 255, blue: 234 / 255))
                .frame(height: 1)
        }
    }

    private func tabItem(_ title: String, asset: String) -> some View {
        tabItem(title) {
            Image(asset)
                .resizable()
                .renderingMode(.template)
        }
    }

    private func tabItem(_ title: String, systemIcon: String) -> some View {
        tabItem(title) {
            Image(systemName: systemIcon)
                .font(.system(size: 18, weight: selectedTab == title ? .semibold : .regular))
        }
    }

    private func tabItem<Icon: View>(_ title: String, @ViewBuilder icon: () -> Icon) -> some View {
        let selected = selectedTab == title

        return StudentMainNoticeButton(title: title, onAction: onAction) {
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
