import SwiftUI

struct StudentMainRanking: View {
    let onAction: (String) -> Void

    var body: some View {
        VStack(spacing: 16) {
            HStack(alignment: .top, spacing: 10) {
                HStack(spacing: 10) {
                    Text("23위")
                        .font(.system(size: 28, weight: .heavy))
                        .tracking(-0.84)
                        .foregroundStyle(StudentPalette.ink)
                        .accessibilityAddTraits(.isHeader)
                    changeBadge
                }
                .frame(height: 33.6)
                Spacer(minLength: 0)
                StudentMainMoreLink(title: "전체 랭킹", onAction: onAction)
            }

            VStack(spacing: 2) {
                row(place: 22, name: "양지우", xp: 450, change: "+38")
                row(place: 23, name: "나", xp: 412, isMine: true)
                row(place: 24, name: "양지우", xp: 401, change: "−11", isDown: true)
            }
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var changeBadge: some View {
        HStack(spacing: 2) {
            Image("RankChangeBlueIcon")
                .resizable()
                .frame(width: 18, height: 18)
                .frame(width: 11)
            Text("5")
                .font(.system(size: 12, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(Color(red: 31 / 255, green: 102 / 255, blue: 224 / 255))
        }
        .padding(.leading, 5)
        .padding(.trailing, 7)
        .frame(height: 22)
        .background(StudentPalette.selected, in: RoundedRectangle(cornerRadius: 2))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("5계단 상승")
    }

    private func row(
        place: Int,
        name: String,
        xp: Int,
        change: String = "",
        isDown: Bool = false,
        isMine: Bool = false
    ) -> some View {
        StudentMainNoticeButton(title: "랭킹 \(place)위 \(name)", onAction: onAction) {
            HStack(spacing: 10) {
                Text("\(place)")
                    .font(.system(size: 14, weight: .heavy))
                    .foregroundStyle(isMine ? StudentPalette.ink : StudentPalette.description)
                    .frame(width: 24)
                Image("HomePersonIcon")
                    .resizable()
                    .frame(width: 17, height: 17)
                    .frame(width: 28, height: 28)
                    .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
                Text(name)
                    .font(.system(size: 14, weight: isMine ? .bold : .regular))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("\(xp) XP")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .minimumScaleFactor(0.8)
                    .frame(width: 49, alignment: .leading)
                Text(change)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(isDown ? StudentPalette.muted : StudentPalette.description)
                    .frame(width: 40, alignment: .trailing)
            }
            .tracking(-0.15)
            .lineLimit(1)
            .padding(.horizontal, 10)
            .frame(height: 44)
            .background(isMine ? StudentPalette.selected : .clear, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(Rectangle())
        }
        .accessibilityValue("\(xp) XP \(change)")
    }
}

#Preview {
    StudentMainRanking(onAction: { _ in })
        .padding(20)
}
