import SwiftUI

struct BattleInvitePanel: View {
    let room: BattleRoom
    let onCopy: () -> Void
    let onShare: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            invite
            details
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 24)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var invite: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("초대 코드")
                .font(.system(size: 13, weight: .semibold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 19.5)

            HStack(spacing: 6) {
                ForEach(Array(room.code.enumerated()), id: \.offset) { _, character in
                    Text(String(character))
                        .font(.system(size: 28, weight: .heavy))
                        .foregroundStyle(StudentPalette.ink)
                        .frame(maxWidth: .infinity)
                        .frame(height: 60)
                        .background(StudentPalette.selected, in: RoundedRectangle(cornerRadius: 6))
                }
            }
            .padding(.top, 10)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("초대 코드 \(room.code)")

            HStack(spacing: 8) {
                chip("코드 복사", icon: "BattleCopyIcon", size: CGSize(width: 14.267, height: 14.267), action: onCopy)
                chip("링크 공유", icon: "BattleLinkIcon", size: CGSize(width: 12.653, height: 13.199), action: onShare)
            }
            .padding(.top, 14)
        }
    }

    private func chip(_ title: String, icon: String, size: CGSize, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(icon)
                    .resizable()
                    .frame(width: size.width, height: size.height)
                    .frame(width: 16, height: 16)
                    .accessibilityHidden(true)

                Text(title)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
            }
            .padding(.horizontal, 14)
            .frame(height: 36)
            .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 4))
            .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
    }

    private var details: some View {
        VStack(alignment: .leading, spacing: 14) {
            ForEach(room.details, id: \.0) { term, value in
                VStack(alignment: .leading, spacing: 2) {
                    Text(term)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(StudentPalette.muted)
                        .frame(height: 18)

                    Text(value)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)
                        .frame(height: 22.5)
                }
                .tracking(-0.15)
                .lineLimit(1)
                .accessibilityElement(children: .combine)
            }
        }
    }
}
