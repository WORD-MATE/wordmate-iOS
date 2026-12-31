import SwiftUI

struct StudentMenuCard<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 0) { content }
            .padding(.horizontal, 17)
            .padding(.vertical, 5)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }
}

/// 22×22 자리 안에 아이콘을 원래 크기로, Figma에서 정한 위치에 놓습니다.
struct StudentMenuIcon: View {
    let name: String
    var x: CGFloat = 0
    var y: CGFloat = 0

    var body: some View {
        Image(name)
            .offset(x: x, y: y)
            .frame(width: 22, height: 22, alignment: .topLeading)
            .accessibilityHidden(true)
    }
}

struct StudentMenuRow<Icon: View, Trailing: View>: View {
    let title: String
    var subtitle: String?
    var showsDivider = true
    @ViewBuilder let icon: Icon
    @ViewBuilder let trailing: Trailing

    var body: some View {
        HStack(spacing: 12) {
            icon

            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 22.5)

                if let subtitle {
                    Text(subtitle)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(StudentPalette.muted)
                        .frame(height: 18)
                }
            }
            .tracking(-0.15)
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)

            trailing
        }
        .frame(height: subtitle != nil ? 56.5 : showsDivider ? 55 : 56)
        .padding(.bottom, showsDivider ? 1 : 0)
        .overlay(alignment: .bottom) {
            if showsDivider {
                StudentPalette.border.frame(height: 1)
            }
        }
        .contentShape(Rectangle())
    }
}

struct StudentMenuLink: View {
    let title: String
    let icon: StudentMenuIcon
    var value: String?
    var showsDivider = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            StudentMenuRow(title: title, showsDivider: showsDivider) {
                icon
            } trailing: {
                if let value {
                    Text(value)
                        .font(.system(size: 13, weight: .regular))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.muted)
                        .lineLimit(1)
                        .fixedSize()
                }

                Image("BattleChevronIcon")
                    .resizable()
                    .frame(width: 18, height: 18)
                    .accessibilityHidden(true)
            }
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }
}
