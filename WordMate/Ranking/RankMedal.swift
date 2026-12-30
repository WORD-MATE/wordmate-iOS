import SwiftUI

enum RankMedal: String {
    case gold = "RankMedalGoldIcon"
    case silver = "RankMedalSilverIcon"
    case bronze = "RankMedalBronzeIcon"
    case topTenPercent = "RankMedalTopIcon"

    var label: String {
        switch self {
        case .gold: "금 배지"
        case .silver: "은 배지"
        case .bronze: "동 배지"
        case .topTenPercent: "상위 10% 배지"
        }
    }
}

struct RankMedalIcon: View {
    let medal: RankMedal
    var size: CGFloat = 16

    var body: some View {
        Image(medal.rawValue)
            .resizable()
            .scaledToFit()
            .frame(height: size * (medal == .topTenPercent ? 0.875 : 0.907))
            .frame(width: size, height: size)
            .accessibilityLabel(medal.label)
    }
}
