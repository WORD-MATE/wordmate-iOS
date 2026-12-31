import SwiftUI

struct BattleSettings {
    var questionStyle = "뜻 보고 영어 고르기"
    var questionCount = "10문항"
    var timeLimit = "10초"
    var capacity = 8
}

struct BattleSettingsForm: View {
    let pack: BattlePack
    @Binding var settings: BattleSettings

    var body: some View {
        VStack(alignment: .leading, spacing: 28) {
            Text("\(pack.title) · \(pack.wordCount)단어")
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(StudentPalette.description)
                .lineLimit(1)
                .frame(height: 21)

            section("문제 방식", options: ["뜻 보고 영어 고르기", "영어 보고 뜻 고르기"], selection: $settings.questionStyle)
            section("문항 수", options: ["10문항", "20문항", "30문항"], selection: $settings.questionCount)
            section("문항당 시간", options: ["5초", "10초", "15초"], selection: $settings.timeLimit)

            BattleCapacityCard(capacity: $settings.capacity)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func section(_ title: String, options: [String], selection: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 14, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 21)
                .accessibilityAddTraits(.isHeader)

            StudentSegmentedTabs(options: options, selection: selection)
        }
    }
}
