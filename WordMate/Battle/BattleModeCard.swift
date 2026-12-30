import SwiftUI

enum BattleMode: CaseIterable, Identifiable {
    case quick
    case create
    case join

    var id: Self { self }

    var title: String {
        switch self {
        case .quick: "빠른 대결"
        case .create: "대결방 만들기"
        case .join: "코드로 참가"
        }
    }

    var summary: String {
        switch self {
        case .quick: "비슷한 실력의 친구와 1:1로 붙어요"
        case .create: "단어팩과 문항을 정하고 친구를 초대해요"
        case .join: "친구나 선생님이 알려준 6자리 코드"
        }
    }

    var icon: String {
        switch self {
        case .quick: "BattleQuickIcon"
        case .create: "BattleCreateIcon"
        case .join: "BattleJoinIcon"
        }
    }

    var iconSize: CGSize {
        switch self {
        case .quick, .create: CGSize(width: 22, height: 22)
        case .join: CGSize(width: 21.083, height: 14.397)
        }
    }
}

struct BattleModeCard: View {
    let mode: BattleMode
    let action: () -> Void

    private var isQuick: Bool { mode == .quick }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(mode.icon)
                    .resizable()
                    .frame(width: mode.iconSize.width, height: mode.iconSize.height)
                    .frame(width: 40, height: 40)
                    .background(
                        isQuick
                            ? StudentPalette.accentInk.opacity(0.08)
                            : Color(red: 232 / 255, green: 233 / 255, blue: 234 / 255),
                        in: RoundedRectangle(cornerRadius: 6)
                    )

                VStack(alignment: .leading, spacing: 2) {
                    Text(mode.title)
                        .font(.system(size: 17, weight: .bold))
                        .tracking(isQuick ? 0 : -0.15)
                        .foregroundStyle(isQuick ? StudentPalette.accentInk : StudentPalette.ink)
                        .frame(height: 25.5)

                    Text(mode.summary)
                        .font(.system(size: 13, weight: .regular))
                        .tracking(isQuick ? 0 : -0.15)
                        .foregroundStyle(isQuick ? StudentPalette.accentInk.opacity(0.65) : StudentPalette.description)
                        .frame(height: 19.5)
                }
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)

                Image(isQuick ? "BattleQuickChevronIcon" : "BattleChevronIcon")
                    .resizable()
                    .frame(width: 18, height: 18)
            }
            .padding(16)
            .frame(height: 79)
            .background(isQuick ? StudentPalette.lime : StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.isButton)
        .accessibilityLabel("\(mode.title), \(mode.summary)")
    }
}
