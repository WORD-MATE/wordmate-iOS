import SwiftUI

struct BattlePackPickerSheet: View {
    @State private var searchText = ""
    @State private var filter = Self.allFilter

    let selected: BattlePack
    let onSelect: (BattlePack) -> Void

    private static let allFilter = "전체"
    private let filters = [Self.allFilter, BattlePack.Source.basic.rawValue, BattlePack.Source.mine.rawValue]

    private var packs: [BattlePack] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        return BattlePack.samples.filter { pack in
            (filter == Self.allFilter || pack.source.rawValue == filter)
                && (query.isEmpty || pack.title.localizedCaseInsensitiveContains(query))
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StudentSheetTitle("단어팩 고르기")

            BattlePackSearchField(text: $searchText)
                .padding(.top, 14)

            StudentFilterChips(options: filters, selection: $filter)
                .padding(.top, 10)

            ScrollView {
                VStack(spacing: 8) {
                    ForEach(packs) { pack in
                        BattlePackOption(pack: pack, isSelected: pack == selected) { onSelect(pack) }
                    }
                }
            }
            .scrollIndicators(.hidden)
            .padding(.top, 12)
        }
        .studentSheetSurface()
        .frame(maxHeight: 640)
    }
}

#Preview("다른 단어팩 고르기 · 789:20572") {
    BattlePackPickerSheet(selected: BattlePack.samples[0], onSelect: { _ in })
}
