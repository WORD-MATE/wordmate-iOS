import SwiftUI

struct StudentWrongNoteView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedTab: WrongNoteTab
    @State private var selectedCategory: WrongNoteCategory?
    @State private var selectedWordPack = "모든 단어팩"
    @State private var selectedPeriod = "전체 기간"
    @State private var selectedSource = "모든 출처"
    @State private var sortOrder: WrongNoteSortOrder = .recent
    @State private var selectedWordIDs: Set<String>
    @State private var wrongWords = WrongNoteWord.samples
    @State private var graduatedWords = WrongNoteWord.graduatedSamples
    @State private var showsNotifications = false
    @State private var showsRetryNotice = false
    @State private var retryNotice = ""

    let onBack: (() -> Void)?
    let onAction: (String) -> Void

    init(
        initiallyShowsGraduated: Bool = false,
        initiallySelectedWordIDs: Set<String> = [],
        onBack: (() -> Void)? = nil,
        onAction: @escaping (String) -> Void = { _ in }
    ) {
        _selectedTab = State(initialValue: initiallyShowsGraduated ? .graduated : .wrong)
        _selectedWordIDs = State(initialValue: initiallySelectedWordIDs)
        self.onBack = onBack
        self.onAction = onAction
    }

    private var tabWords: [WrongNoteWord] {
        wrongWords
    }

    private var visibleWords: [WrongNoteWord] {
        var words = tabWords.filter { word in
            (selectedCategory == nil || word.category == selectedCategory)
                && (selectedWordPack == "모든 단어팩" || word.wordPack == selectedWordPack)
                && periodMatches(word)
                && (selectedSource == "모든 출처" || word.source == selectedSource)
        }

        switch sortOrder {
        case .recent:
            words.sort { $0.daysAgo < $1.daysAgo }
        case .mostWrong:
            words.sort { $0.wrongCount > $1.wrongCount }
        }
        return words
    }

    private var selectedVisibleCount: Int {
        visibleWords.filter { selectedWordIDs.contains($0.id) }.count
    }

    var body: some View {
        VStack(spacing: 0) {
            header

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    description
                        .padding(.top, 4)

                    tabs
                        .padding(.top, 16)

                    if selectedTab == .wrong {
                        filters
                            .padding(.top, 12)

                        categoryChips
                            .padding(.top, 16)

                        listActions
                            .padding(.top, 12)

                        wordGrid
                            .padding(.top, 20)
                    } else {
                        graduatedDescription
                            .padding(.top, 16)

                        graduatedGrid
                            .padding(.top, 12)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
            .scrollIndicators(.hidden)
            .overlay(alignment: .bottom) {
                if selectedTab == .wrong, selectedVisibleCount > 0 {
                    StudentWrongNoteSelectionToolbar(
                        selectedCount: selectedVisibleCount,
                        onGraduate: graduateSelectedWords,
                        onDelete: deleteSelectedWords
                    )
                    .padding(.bottom, 16)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
            }

            StudentMainBottomBar(onAction: onAction, selectedTab: "")
        }
        .foregroundStyle(WrongNotePalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .ignoresSafeArea(.container, edges: .bottom)
        .overlay(alignment: .top) {
            if showsNotifications {
                StudentNotificationOverlay(onAction: onAction)
                    .padding(.horizontal, 20)
                    .padding(.top, 56)
                    .transition(.opacity.combined(with: .move(edge: .top)))
                    .zIndex(1)
            }
        }
        .alert("다시 풀기", isPresented: $showsRetryNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text(retryNotice)
        }
        .accessibilityIdentifier("wrong-note-screen")
    }

    private var header: some View {
        HStack(spacing: 4) {
            Button {
                if let onBack {
                    onBack()
                } else {
                    dismiss()
                }
            } label: {
                Image("WrongNoteBackIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("뒤로")
            .padding(.leading, -8)

            Text("오답노트")
                .font(.system(size: 17, weight: .bold))
                .tracking(-0.15)
                .accessibilityAddTraits(.isHeader)

            Spacer()

            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    showsNotifications.toggle()
                }
            } label: {
                Image("WrongNoteBellIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
                    .overlay(alignment: .topLeading) {
                        Circle()
                            .fill(WrongNotePalette.notificationRed)
                            .frame(width: 8, height: 8)
                            .overlay(Circle().stroke(Color.white, lineWidth: 2))
                            .offset(x: 23, y: 8)
                    }
            }
            .buttonStyle(.plain)
            .accessibilityLabel("알림")
            .accessibilityValue(showsNotifications ? "열림" : "읽지 않은 알림 있음")
            .accessibilityHint("알림 오버레이를 표시하거나 닫습니다.")
        }
        .padding(.horizontal, 20)
        .frame(height: 56)
        .background(.white)
    }

    private var description: some View {
        Text("틀린 단어는 문제 방식별로 따로 보관돼요. 외운 단어는 졸업시켜 정리하세요.")
            .font(.system(size: 14, weight: .regular))
            .tracking(-0.15)
            .lineSpacing(4)
            .foregroundStyle(WrongNotePalette.secondaryText)
            .fixedSize(horizontal: false, vertical: true)
            .accessibilityIdentifier("wrong-note-description")
    }

    private var tabs: some View {
        HStack(spacing: 2) {
            tabButton(.wrong, title: "오답", count: wrongWords.count)
            tabButton(.graduated, title: "졸업", count: graduatedWords.count)
        }
        .padding(3)
        .frame(height: 38)
        .background(WrongNotePalette.controlFill, in: RoundedRectangle(cornerRadius: 6))
    }

    private func tabButton(_ tab: WrongNoteTab, title: String, count: Int) -> some View {
        let isSelected = selectedTab == tab
        return Button {
            withAnimation(.easeInOut(duration: 0.16)) {
                selectedTab = tab
                selectedCategory = nil
                selectedWordPack = "모든 단어팩"
                selectedPeriod = "전체 기간"
                selectedSource = "모든 출처"
                selectedWordIDs.removeAll()
            }
        } label: {
            HStack(spacing: 4) {
                Text(title)
                Text("\(count)")
                    .opacity(isSelected ? 0.64 : 0.58)
            }
            .font(.system(size: 13, weight: isSelected ? .bold : .semibold))
            .tracking(-0.15)
            .foregroundStyle(isSelected ? WrongNotePalette.ink : WrongNotePalette.muted)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                if isSelected {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.white)
                        .shadow(color: .black.opacity(0.14), radius: 2, x: 0, y: 1)
                }
            }
            .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(title) \(count)개")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var filters: some View {
        HStack(spacing: 6) {
            dropdown(
                title: selectedWordPack,
                options: ["모든 단어팩", "수능 필수 영단어 Day 12", "교과서 2학년 3단원", "토익 빈출 동사"],
                selection: $selectedWordPack
            )
            dropdown(
                title: selectedPeriod,
                options: ["전체 기간", "오늘", "최근 7일", "최근 30일"],
                selection: $selectedPeriod
            )
            dropdown(
                title: selectedSource,
                options: ["모든 출처", "학습", "대결", "오늘의 문장"],
                selection: $selectedSource
            )
        }
    }

    private func dropdown(title: String, options: [String], selection: Binding<String>) -> some View {
        Menu {
            Picker(title, selection: selection) {
                ForEach(options, id: \.self) { option in
                    Text(option).tag(option)
                }
            }
        } label: {
            HStack(spacing: 4) {
                Text(title)
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .lineLimit(1)
                    .minimumScaleFactor(0.76)
                    .foregroundStyle(WrongNotePalette.ink)

                Spacer(minLength: 0)

                Image("WrongNoteDropdownIcon")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .accessibilityHidden(true)
            }
            .padding(.leading, 12)
            .padding(.trailing, 8)
            .frame(maxWidth: .infinity)
            .frame(height: 40)
            .background(WrongNotePalette.controlFill, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityHint("필터 선택 메뉴를 엽니다.")
    }

    private var categoryChips: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 6) {
                categoryChip(title: "전체", count: tabWords.count, category: nil)
                ForEach(WrongNoteCategory.allCases) { category in
                    categoryChip(title: category.title, count: categoryCount(category), category: category)
                }
            }
        }
        .scrollIndicators(.hidden)
        .accessibilityIdentifier("wrong-note-categories")
    }

    private func categoryChip(title: String, count: Int, category: WrongNoteCategory?) -> some View {
        let isSelected = selectedCategory == category
        return Button {
            withAnimation(.easeInOut(duration: 0.16)) {
                selectedCategory = category
                selectedWordIDs.removeAll()
            }
        } label: {
            HStack(spacing: 6) {
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .tracking(-0.15)
                Text("\(count)")
                    .font(.system(size: 13, weight: .medium))
                    .opacity(0.6)
            }
            .foregroundStyle(isSelected ? Color.white : WrongNotePalette.secondaryText)
            .padding(.horizontal, 12)
            .frame(height: 34)
            .background(isSelected ? WrongNotePalette.ink : WrongNotePalette.controlFill, in: RoundedRectangle(cornerRadius: 4))
            .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(title) \(count)개")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var listActions: some View {
        HStack(spacing: 8) {
            HStack(spacing: 2) {
                sortButton(.recent, title: "최근 틀린 순")
                sortButton(.mostWrong, title: "많이 틀린 순")
            }
            .padding(3)
            .frame(width: 188, height: 38)
            .background(WrongNotePalette.controlFill, in: RoundedRectangle(cornerRadius: 6))

            Spacer(minLength: 0)

            Button(action: retryVisibleWords) {
                HStack(spacing: 8) {
                    Image("WrongNoteRetryAllIcon")
                        .resizable()
                        .frame(width: 16, height: 16)
                        .accessibilityHidden(true)
                    Text(retryButtonTitle)
                        .font(.system(size: 13, weight: .bold))
                        .tracking(-0.15)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
                .foregroundStyle(WrongNotePalette.ink)
                .padding(.horizontal, 14)
                .frame(height: 36)
                .background(WrongNotePalette.lime, in: RoundedRectangle(cornerRadius: 4))
            }
            .buttonStyle(.plain)
            .accessibilityHint("현재 보이는 오답 단어를 다시 풀 수 있도록 준비합니다.")
            .disabled(visibleWords.isEmpty)
            .opacity(visibleWords.isEmpty ? 0.5 : 1)
        }
    }

    private var retryButtonTitle: String {
        selectedVisibleCount == 0 ? "전체 다시 풀기" : "\(selectedVisibleCount)개 다시 풀기"
    }

    private func sortButton(_ order: WrongNoteSortOrder, title: String) -> some View {
        let isSelected = sortOrder == order
        return Button {
            withAnimation(.easeInOut(duration: 0.16)) {
                sortOrder = order
            }
        } label: {
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .tracking(-0.15)
                .lineLimit(1)
                .minimumScaleFactor(0.86)
                .foregroundStyle(isSelected ? WrongNotePalette.ink : WrongNotePalette.muted)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background {
                    if isSelected {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.16), radius: 2, x: 0, y: 1)
                    }
                }
                .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    @ViewBuilder
    private var wordGrid: some View {
        if visibleWords.isEmpty {
            Text("조건에 맞는 단어가 없어요.")
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(WrongNotePalette.muted)
                .frame(maxWidth: .infinity, minHeight: 120)
                .accessibilityIdentifier("wrong-note-empty-state")
        } else {
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8)], spacing: 8) {
                ForEach(visibleWords) { word in
                    wordCard(word)
                }
            }
            .animation(.easeInOut(duration: 0.18), value: visibleWords.map(\.id))
        }
    }

    private var graduatedDescription: some View {
        Text("졸업한 단어를 다시 틀리면 오답 목록으로 돌아와요.")
            .font(.system(size: 13, weight: .regular))
            .tracking(-0.15)
            .foregroundStyle(WrongNotePalette.muted)
            .frame(height: 20, alignment: .top)
    }

    private var graduatedGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8)], spacing: 8) {
            ForEach(graduatedWords) { word in
                StudentWrongNoteGraduatedCard(
                    category: word.category.title,
                    word: word.word,
                    meaning: word.meaning,
                    wrongCount: word.wrongCount,
                    graduatedDate: word.dateText
                )
            }
        }
    }

    private func wordCard(_ word: WrongNoteWord) -> some View {
        let isSelected = selectedWordIDs.contains(word.id)
        return Button {
            withAnimation(.easeInOut(duration: 0.15)) {
                if isSelected {
                    selectedWordIDs.remove(word.id)
                } else {
                    selectedWordIDs.insert(word.id)
                }
            }
        } label: {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 4) {
                    Text(word.category.title)
                        .font(.system(size: 12, weight: .semibold))
                        .tracking(-0.1)
                        .lineLimit(1)
                        .minimumScaleFactor(0.76)
                        .foregroundStyle(WrongNotePalette.secondaryText)
                        .padding(.horizontal, 7)
                        .frame(height: 22)
                        .background(isSelected ? WrongNotePalette.selectedBadge : WrongNotePalette.badge, in: RoundedRectangle(cornerRadius: 2))

                    Spacer(minLength: 0)

                    selectionMark(isSelected: isSelected)
                }
                .frame(height: 26)

                Text(word.word)
                    .font(.system(size: 17, weight: .heavy))
                    .tracking(-0.34)
                    .lineLimit(1)
                    .minimumScaleFactor(0.78)
                    .foregroundStyle(WrongNotePalette.ink)
                    .frame(maxWidth: .infinity, minHeight: 25.5, maxHeight: 25.5, alignment: .leading)

                Text(word.meaning)
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.1)
                    .lineLimit(1)
                    .minimumScaleFactor(0.82)
                    .foregroundStyle(WrongNotePalette.secondaryText)
                    .frame(maxWidth: .infinity, minHeight: 19.5, maxHeight: 19.5, alignment: .leading)

                Spacer(minLength: 0)

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 3) {
                        Image("WrongNoteWrongCountIcon")
                            .resizable()
                            .frame(width: 14, height: 14)
                            .accessibilityHidden(true)
                        Text("\(word.wrongCount)회")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(WrongNotePalette.wrongRed)
                    }

                    Text("\(word.source) · \(word.dateText)")
                        .font(.system(size: 12, weight: .regular))
                        .tracking(-0.1)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .foregroundStyle(WrongNotePalette.muted)
                }
                .padding(.top, 6)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: 169)
            .background(isSelected ? WrongNotePalette.selectedCard : WrongNotePalette.card, in: RoundedRectangle(cornerRadius: 8))
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(word.word), \(word.meaning), \(word.category.title), \(word.wrongCount)회 오답, \(word.source) \(word.dateText)")
        .accessibilityValue(isSelected ? "선택됨" : "선택 안 됨")
        .accessibilityHint("탭하여 다시 풀 단어로 선택하거나 선택 해제합니다.")
    }

    private func selectionMark(isSelected: Bool) -> some View {
        ZStack {
            Circle()
                .fill(isSelected ? WrongNotePalette.lime : Color.clear)
            Circle()
                .strokeBorder(isSelected ? WrongNotePalette.lime : WrongNotePalette.selectionBorder, lineWidth: 1.5)
            if isSelected {
                Image("WrongNoteCheckIcon")
                    .resizable()
                    .frame(width: 14, height: 14)
            }
        }
        .frame(width: 22, height: 22)
        .accessibilityHidden(true)
    }

    private var retryScopeCount: Int {
        selectedVisibleCount > 0 ? selectedVisibleCount : visibleWords.count
    }

    private func retryVisibleWords() {
        guard retryScopeCount > 0 else { return }
        let target = selectedVisibleCount > 0 ? "선택한 단어" : "현재 목록의 단어"
        retryNotice = "\(target) \(retryScopeCount)개를 다시 풀 목록으로 준비했어요."
        showsRetryNotice = true
    }

    private func graduateSelectedWords() {
        let words = visibleWords.filter { selectedWordIDs.contains($0.id) }
        withAnimation(.easeInOut(duration: 0.18)) {
            graduatedWords.insert(contentsOf: words, at: 0)
            removeFromWrongWords(words)
        }
    }

    private func deleteSelectedWords() {
        let words = visibleWords.filter { selectedWordIDs.contains($0.id) }
        withAnimation(.easeInOut(duration: 0.18)) {
            removeFromWrongWords(words)
        }
    }

    private func removeFromWrongWords(_ words: [WrongNoteWord]) {
        let ids = Set(words.map(\.id))
        wrongWords.removeAll { ids.contains($0.id) }
        selectedWordIDs.subtract(ids)
    }

    private func categoryCount(_ category: WrongNoteCategory) -> Int {
        tabWords.filter { $0.category == category }.count
    }

    private func periodMatches(_ word: WrongNoteWord) -> Bool {
        switch selectedPeriod {
        case "오늘":
            return word.daysAgo == 0
        case "최근 7일":
            return word.daysAgo < 7
        case "최근 30일":
            return word.daysAgo < 30
        default:
            return true
        }
    }
}

private enum WrongNoteTab {
    case wrong
    case graduated
}

private enum WrongNoteSortOrder {
    case recent
    case mostWrong
}

private enum WrongNoteCategory: String, CaseIterable, Identifiable {
    case koreanMultipleChoice
    case englishMultipleChoice
    case englishToKorean
    case koreanToEnglish

    var id: String { rawValue }

    var title: String {
        switch self {
        case .koreanMultipleChoice: "한국어 4지선다"
        case .englishMultipleChoice: "영어 4지선다"
        case .englishToKorean: "영→한 직접 입력"
        case .koreanToEnglish: "한→영 직접 입력"
        }
    }
}

private struct WrongNoteWord: Identifiable {
    let id: String
    let word: String
    let meaning: String
    let category: WrongNoteCategory
    let wrongCount: Int
    let source: String
    let dateText: String
    let daysAgo: Int
    let wordPack: String

    static let samples = [
        WrongNoteWord(id: "anticipate", word: "anticipate", meaning: "예상하다, 기대하다", category: .englishMultipleChoice, wrongCount: 3, source: "학습", dateText: "11.08", daysAgo: 0, wordPack: "수능 필수 영단어 Day 12"),
        WrongNoteWord(id: "apparent", word: "apparent", meaning: "명백한, 겉보기의", category: .koreanMultipleChoice, wrongCount: 2, source: "대결", dateText: "11.08", daysAgo: 0, wordPack: "교과서 2학년 3단원"),
        WrongNoteWord(id: "distinguish", word: "distinguish", meaning: "구별하다", category: .englishToKorean, wrongCount: 4, source: "학습", dateText: "11.07", daysAgo: 1, wordPack: "수능 필수 영단어 Day 12"),
        WrongNoteWord(id: "adequate", word: "adequate", meaning: "충분한, 적절한", category: .koreanToEnglish, wrongCount: 1, source: "학습", dateText: "11.06", daysAgo: 2, wordPack: "수능 필수 영단어 Day 12"),
        WrongNoteWord(id: "emerge", word: "emerge", meaning: "나타나다, 드러나다", category: .koreanMultipleChoice, wrongCount: 1, source: "대결", dateText: "11.05", daysAgo: 3, wordPack: "교과서 2학년 3단원"),
        WrongNoteWord(id: "consistent", word: "consistent", meaning: "일관된, 한결같은", category: .englishMultipleChoice, wrongCount: 2, source: "학습", dateText: "11.04", daysAgo: 4, wordPack: "수능 필수 영단어 Day 12"),
        WrongNoteWord(id: "assume", word: "assume", meaning: "가정하다, 떠맡다", category: .koreanMultipleChoice, wrongCount: 1, source: "오늘의 문장", dateText: "11.03", daysAgo: 5, wordPack: "토익 빈출 동사")
    ]

    static let graduatedSamples = [
        WrongNoteWord(id: "achieve", word: "achieve", meaning: "성취하다, 이루다", category: .koreanMultipleChoice, wrongCount: 2, source: "학습", dateText: "11.06", daysAgo: 2, wordPack: "수능 필수 영단어 Day 12"),
        WrongNoteWord(id: "capable", word: "capable", meaning: "~할 수 있는, 유능한", category: .koreanToEnglish, wrongCount: 3, source: "학습", dateText: "11.02", daysAgo: 6, wordPack: "수능 필수 영단어 Day 12")
    ]
}

private enum WrongNotePalette {
    static let ink = Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
    static let secondaryText = Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
    static let muted = Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255)
    static let controlFill = Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255)
    static let card = Color(red: 248 / 255, green: 249 / 255, blue: 250 / 255)
    static let badge = Color(red: 230 / 255, green: 232 / 255, blue: 235 / 255)
    static let selectedCard = Color(red: 230 / 255, green: 232 / 255, blue: 235 / 255)
    static let selectedBadge = Color(red: 209 / 255, green: 211 / 255, blue: 214 / 255)
    static let lime = Color(red: 182 / 255, green: 224 / 255, blue: 42 / 255)
    static let selectionBorder = Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255)
    static let wrongRed = Color(red: 193 / 255, green: 61 / 255, blue: 44 / 255)
    static let notificationRed = Color(red: 240 / 255, green: 62 / 255, blue: 62 / 255)
}

#Preview("오답노트") {
    StudentWrongNoteView()
}

#Preview("오답노트 졸업") {
    StudentWrongNoteView(initiallyShowsGraduated: true)
}

#Preview("오답노트 선택") {
    StudentWrongNoteView(initiallySelectedWordIDs: ["anticipate"])
}
