import SwiftUI

enum AchievementIconKind: CaseIterable {
    case streak, friends, win, pack, words, first, morning, battle, wrong

    /// Image and its position inside the 28pt icon box.
    fileprivate var artwork: (name: String, frame: CGRect)? {
        switch self {
        case .streak: ("AchievementStreakIcon", CGRect(x: 3.5, y: 1.174, width: 24.5, height: 23.393))
        case .friends: ("AchievementFriendsIcon", CGRect(x: 0.583, y: 4.841, width: 26.833, height: 18.317))
        case .win: ("AchievementWinIcon", CGRect(x: 4.906, y: 1.12, width: 18.188, height: 25.758))
        case .pack: ("AchievementPackIcon", CGRect(x: 4.083, y: 2.565, width: 19.833, height: 22.306))
        case .words: nil
        case .first: ("AchievementFirstIcon", CGRect(x: 1.168, y: 1.646, width: 25.188, height: 25.188))
        case .morning: ("XPSunIcon", CGRect(x: 2.408, y: 2.344, width: 23.184, height: 23.31))
        case .battle: ("AchievementBattleIcon", CGRect(x: 2.262, y: 2.321, width: 23.474, height: 23.345))
        case .wrong: ("AchievementWrongIcon", CGRect(x: 1.106, y: 7.468, width: 25.787, height: 13.067))
        }
    }
}

struct AchievementIcon: View {
    let kind: AchievementIconKind
    var size: CGFloat = 28

    var body: some View {
        if let artwork = kind.artwork {
            let scale = size / 28
            Image(artwork.name)
                .resizable()
                .frame(width: artwork.frame.width * scale, height: artwork.frame.height * scale)
                .offset(x: artwork.frame.minX * scale, y: artwork.frame.minY * scale)
                .frame(width: size, height: size, alignment: .topLeading)
        } else {
            LearningFlashcardIcon(size: size)
        }
    }
}

#Preview {
    HStack {
        ForEach(AchievementIconKind.allCases, id: \.self) { AchievementIcon(kind: $0) }
    }
}
