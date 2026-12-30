import SwiftUI

struct RankingRow: View {
    let entry: RankingEntry

    var body: some View {
        HStack(spacing: 12) {
            Text("\(entry.rank)")
                .font(.system(size: 16, weight: .heavy))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .fixedSize()
                .frame(width: 28)

            person
            change

            (
                Text(entry.xp.formatted())
                    .font(.system(size: 15, weight: .heavy))
                + Text(" XP")
                    .font(.system(size: 11, weight: .heavy))
                    .foregroundStyle(StudentPalette.muted)
            )
            .tracking(-0.15)
            .foregroundStyle(StudentPalette.ink)
            .frame(width: 80, alignment: .trailing)
        }
        .lineLimit(1)
        .frame(height: 66)
        .accessibilityElement(children: .combine)
    }

    private var person: some View {
        HStack(spacing: 12) {
            StudentAvatarTile(size: 40, iconSize: 25)

            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 6) {
                    Text(entry.name)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(StudentPalette.ink)

                    if let medal = entry.medal {
                        RankMedalIcon(medal: medal)
                    }

                    if entry.isMe {
                        Text("나")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(StudentPalette.accentInk)
                            .padding(.horizontal, 7)
                            .frame(height: 22)
                            .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 2))
                    }
                }
                .frame(height: 22.5)

                Text("\(entry.classroom) · \(entry.tier)")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)
            }
            .tracking(-0.15)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    private var change: some View {
        switch entry.change {
        case .blue(let steps):
            changeLabel(steps, icon: "RankChangeBlueIcon", color: Color(red: 31 / 255, green: 102 / 255, blue: 224 / 255))
        case .red(let steps):
            changeLabel(steps, icon: "RankChangeRedIcon", color: Color(red: 208 / 255, green: 31 / 255, blue: 38 / 255))
        case .none:
            Text("-")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(StudentPalette.muted)
                .frame(width: 32, alignment: .trailing)
                .accessibilityLabel("순위 변동 없음")
        }
    }

    private func changeLabel(_ steps: Int, icon: String, color: Color) -> some View {
        HStack(spacing: 2) {
            Image(icon)
                .resizable()
                .frame(width: 18, height: 18)
                .frame(width: 11, height: 18, alignment: .leading)
                .offset(x: -4)

            Text("\(steps)")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(color)
        }
        .frame(width: 32, alignment: .trailing)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("순위 변동 \(steps)")
    }
}
