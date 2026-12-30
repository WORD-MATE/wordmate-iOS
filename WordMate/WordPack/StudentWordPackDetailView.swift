import SwiftUI

struct StudentWordPackDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var noticeTitle = ""
    @State private var showsNotice = false
    @State private var showsReport: Bool
    @State private var showsDelete: Bool
    @State private var editingWord: WordPackDetailWord?
    @State private var hidesMeanings: Bool
    @State private var revealedWordIDs = Set<UUID>()

    private let kind: WordPackDetailKind
    private let initialReportReason: WordPackReportReason?
    private let initialReportDetail: String
    @State private var words: [WordPackDetailWord]

    init(
        kind: WordPackDetailKind = .mine,
        initiallyHidesMeanings: Bool = false,
        initiallyShowsReport: Bool = false,
        initiallyShowsDelete: Bool = false,
        initiallyEditsFirstWord: Bool = false,
        initialReportReason: WordPackReportReason? = nil,
        initialReportDetail: String = ""
    ) {
        self.kind = kind
        self.initialReportReason = initialReportReason
        self.initialReportDetail = initialReportDetail
        _hidesMeanings = State(initialValue: initiallyHidesMeanings)
        _showsReport = State(initialValue: initiallyShowsReport)
        _showsDelete = State(initialValue: initiallyShowsDelete)
        let samples = WordPackDetailWord.samples
        _words = State(initialValue: samples)
        _editingWord = State(initialValue: initiallyEditsFirstWord ? samples.first : nil)
    }

    var body: some View {
        VStack(spacing: 0) {
            header

            Text(kind.summary)
                .font(.system(size: 14, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(WordPackDetailPalette.description)
                .frame(maxWidth: .infinity, minHeight: 25, alignment: .leading)
                .padding(.horizontal, 20)

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    filterTabs
                        .padding(.top, 16)

                    wordSection
                        .padding(.top, 32)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 16)
            }
            .scrollIndicators(.hidden)

            bottomActions

            StudentMainBottomBar(onAction: showGuide, selectedTab: "단어팩")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .foregroundStyle(WordPackDetailPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentBottomSheetOverlay(isPresented: showsReport) {
            StudentWordPackReportSheet(
                title: kind.title,
                initialReason: initialReportReason,
                initialDetail: initialReportDetail,
                onSubmit: {
                    showsReport = false
                    showGuide("신고하기")
                },
                onCancel: { showsReport = false }
            )
        }
        .studentBottomSheetOverlay(isPresented: showsDelete) {
            StudentConfirmSheet(
                title: "'\(kind.title)'을 삭제할까요?",
                messages: [
                    "단어 \(words.count)개가 함께 삭제되고 복구할 수 없어요.",
                    "공유 중이었다면 공유 링크도 더는 열리지 않아요."
                ],
                confirmTitle: "삭제",
                onConfirm: {
                    showsDelete = false
                    showGuide("단어팩 삭제")
                },
                onCancel: { showsDelete = false }
            )
        }
        .studentBottomSheetOverlay(isPresented: editingWord != nil) {
            if let editingWord {
                StudentWordEditSheet(
                    english: editingWord.english,
                    meaning: editingWord.meaning,
                    onSave: { english, meaning in
                        update(editingWord, english: english, meaning: meaning)
                        self.editingWord = nil
                    },
                    onCancel: { self.editingWord = nil }
                )
            }
        }
        .alert(noticeTitle, isPresented: $showsNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("이 기능은 아직 연결되지 않았어요.")
        }
    }

    private var header: some View {
        HStack(spacing: 4) {
            Button {
                dismiss()
            } label: {
                Image("WordPackDetailBackIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 32, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("뒤로")

            Text(kind.title)
                .font(.system(size: 17, weight: .bold))
                .tracking(-0.15)
                .lineLimit(1)
                .accessibilityAddTraits(.isHeader)

            Spacer(minLength: 0)

            HStack(spacing: 4) {
                switch kind {
                case .basic:
                    headerAction("단어팩 신고", icon: "WordPackDetailReportIcon", iconSize: CGSize(width: 19.327, height: 19.282)) {
                        showsReport = true
                    }
                case .mine:
                    headerAction("공유", icon: "WordPackDetailShareIcon", iconSize: CGSize(width: 17.398, height: 18.148))
                    headerAction("단어팩 수정", icon: "WordPackDetailHeaderEditIcon")
                    headerAction("단어팩 삭제", icon: "WordPackDetailHeaderDeleteIcon") {
                        showsDelete = true
                    }
                }

                Button {
                    showGuide("알림")
                } label: {
                    Image("WordPackDetailBellIcon")
                        .resizable()
                        .frame(width: 22, height: 22)
                        .frame(width: 40, height: 40)
                        .contentShape(Rectangle())
                        .overlay(alignment: .topTrailing) {
                            Circle()
                                .fill(WordPackDetailPalette.unread)
                                .frame(width: 8, height: 8)
                                .overlay(Circle().stroke(Color.white, lineWidth: 2))
                                .padding(.top, 8)
                                .padding(.trailing, 9)
                        }
                }
                .buttonStyle(.plain)
                .accessibilityLabel("알림")
                .accessibilityHint("알림 기능 안내를 표시합니다.")
            }
        }
        .padding(.horizontal, 20)
        .frame(height: 56)
        .background(Color.white.opacity(0.88))
    }

    private func headerAction(
        _ title: String,
        icon: String,
        iconSize: CGSize = CGSize(width: 22, height: 22),
        action: (() -> Void)? = nil
    ) -> some View {
        Button {
            if let action {
                action()
            } else {
                showGuide(title)
            }
        } label: {
            Image(icon)
                .resizable()
                .frame(width: iconSize.width, height: iconSize.height)
                .frame(width: 40, height: 40)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityHint("기능 안내를 표시합니다.")
    }

    private var filterTabs: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 6) {
                ForEach(WordPackDetailFilter.allCases) { filter in
                    filterChip(filter)
                }
            }
        }
        .scrollIndicators(.hidden)
    }

    private func filterChip(_ filter: WordPackDetailFilter) -> some View {
        Button {
            showGuide(filter.title)
        } label: {
            HStack(spacing: 6) {
                if let status = filter.status {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(status.color)
                        .frame(width: 8, height: 8)
                } else if filter == .favorites {
                    Image("WordPackDetailFilterFavoriteIcon")
                        .resizable()
                        .frame(width: 14, height: 14)
                }

                Text(filter.title)
                    .font(.system(size: 13, weight: .semibold))
                    .tracking(-0.15)

                Text("\(filter.count)")
                    .font(.system(size: 13, weight: .medium))
                    .opacity(filter == .all ? 0.6 : 0.6)
                    .monospacedDigit()
            }
            .foregroundStyle(filter == .all ? Color.white : WordPackDetailPalette.description)
            .padding(.horizontal, 12)
            .frame(height: 34)
            .background(
                filter == .all ? WordPackDetailPalette.ink : WordPackDetailPalette.control,
                in: RoundedRectangle(cornerRadius: 4)
            )
            .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(filter.title) \(filter.count)개")
        .accessibilityHint("필터 기능 안내를 표시합니다.")
    }

    private var wordSection: some View {
        VStack(spacing: 0) {
            filterControls

            Rectangle()
                .fill(WordPackDetailPalette.border)
                .frame(height: 1)

            LazyVStack(spacing: 0) {
                ForEach(Array(words.enumerated()), id: \.element.id) { index, word in
                    wordRow(word)
                        .overlay(alignment: .bottom) {
                            if index < words.count - 1 {
                                Rectangle()
                                    .fill(WordPackDetailPalette.border)
                                    .frame(height: 1)
                            }
                        }
                }
            }
        }
        .padding(.horizontal, 21)
        .padding(.top, 9)
        .padding(.bottom, 4)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(WordPackDetailPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var filterControls: some View {
        HStack(spacing: 12) {
            Button {
                showGuide("단어 검색")
            } label: {
                HStack(spacing: 12) {
                    Image("WordPackDetailSearchIcon")
                        .resizable()
                        .frame(width: 14, height: 14)
                        .accessibilityHidden(true)

                    Text("단어나 뜻으로 찾기")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundStyle(WordPackDetailPalette.muted)
                        .lineLimit(1)

                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 14)
                .frame(width: 206, height: 38)
                .background(WordPackDetailPalette.control, in: RoundedRectangle(cornerRadius: 6))
                .contentShape(RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
            .accessibilityLabel("단어나 뜻으로 찾기")
            .accessibilityHint("검색 기능 안내를 표시합니다.")

            Button {
                withAnimation(.easeInOut(duration: 0.18)) {
                    hidesMeanings.toggle()
                    revealedWordIDs.removeAll()
                }
            } label: {
                HStack(spacing: 10) {
                    Text("뜻 가리기")
                        .font(.system(size: 13, weight: .semibold))
                        .tracking(-0.15)
                        .foregroundStyle(WordPackDetailPalette.description)
                        .lineLimit(1)

                    ZStack(alignment: hidesMeanings ? .trailing : .leading) {
                        Capsule()
                            .fill(hidesMeanings ? WordPackDetailPalette.lime : WordPackDetailPalette.switchTrack)
                        Circle()
                            .fill(Color.white)
                            .frame(width: 20, height: 20)
                            .padding(.horizontal, 3)
                    }
                    .frame(width: 44, height: 26)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("뜻 가리기")
            .accessibilityValue(hidesMeanings ? "켬" : "끔")
            .accessibilityHint("단어 목록의 뜻을 가리거나 표시합니다.")
        }
        .frame(width: 320, height: 38)
        .padding(.top, 8)
        .padding(.bottom, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func wordRow(_ word: WordPackDetailWord) -> some View {
        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 4)
                .fill(word.status.color)
                .frame(width: 8, height: 8)
                .accessibilityHidden(true)

            Button {
                if isMeaningHidden(word) {
                    revealedWordIDs.insert(word.id)
                } else {
                    showGuide(word.english)
                }
            } label: {
                VStack(alignment: .leading, spacing: 0) {
                    Text(word.english)
                        .font(.system(size: 17, weight: .bold))
                        .tracking(-0.17)
                        .foregroundStyle(WordPackDetailPalette.ink)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, minHeight: 25.5, maxHeight: 25.5, alignment: .leading)

                    if isMeaningHidden(word) {
                        hiddenMeaningLabel
                    } else {
                        Text(word.meaning)
                            .font(.system(size: 14, weight: .regular))
                            .tracking(-0.15)
                            .foregroundStyle(WordPackDetailPalette.description)
                            .lineLimit(1)
                            .frame(maxWidth: .infinity, minHeight: 21, maxHeight: 21, alignment: .leading)
                            .padding(.top, 2)
                    }
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(isMeaningHidden(word) ? "\(word.english), 뜻 가려짐" : "\(word.english), \(word.meaning)")
            .accessibilityHint(isMeaningHidden(word) ? "뜻을 표시합니다." : "단어 기능 안내를 표시합니다.")

            HStack(spacing: 2) {
                rowAction("\(word.english) 발음 듣기") {
                    WordPackDetailSpeakerIcon()
                }
                rowAction(
                    "\(word.english) 즐겨찾기",
                    image: word.isFavorite ? kind.selectedFavoriteIcon : "WordPackDetailFavoriteIcon"
                )
                if kind == .mine {
                    rowAction("\(word.english) 수정", image: "WordPackDetailRowEditIcon") {
                        editingWord = word
                    }
                    rowAction("\(word.english) 삭제", image: "WordPackDetailRowDeleteIcon")
                }
            }
            .frame(height: 36)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: isMeaningHidden(word) ? 80.5 : 78)
        .accessibilityElement(children: .contain)
    }

    private var hiddenMeaningLabel: some View {
        Text("눌러서 뜻 보기")
            .font(.system(size: 13, weight: .regular))
            .foregroundStyle(WordPackDetailPalette.muted)
            .lineLimit(1)
            .fixedSize()
            .padding(.horizontal, 8)
            .frame(height: 23.5)
            .background(WordPackDetailPalette.control, in: RoundedRectangle(cornerRadius: 4))
            .padding(.leading, -8)
            .padding(.top, 2)
    }

    private func isMeaningHidden(_ word: WordPackDetailWord) -> Bool {
        hidesMeanings && !revealedWordIDs.contains(word.id)
    }

    private func rowAction<Icon: View>(
        _ title: String,
        action: (() -> Void)? = nil,
        @ViewBuilder icon: () -> Icon
    ) -> some View {
        Button {
            if let action {
                action()
            } else {
                showGuide(title)
            }
        } label: {
            icon()
                .frame(width: 36, height: 36)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityHint("기능 안내를 표시합니다.")
    }

    private func rowAction(_ title: String, image: String, action: (() -> Void)? = nil) -> some View {
        rowAction(title, action: action) {
            Image(image)
                .resizable()
                .frame(width: 18, height: 18)
        }
    }

    private var bottomActions: some View {
        HStack(spacing: 12) {
            Button {
                showGuide("학습 시작")
            } label: {
                Text("학습 시작")
                    .font(.system(size: 15, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(WordPackDetailPalette.buttonInk)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(WordPackDetailPalette.lime, in: RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
            .accessibilityHint("학습 기능 안내를 표시합니다.")

            if kind == .mine {
                addWordButton
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 13)
        .padding(.bottom, 12)
        .background(Color.white)
        .overlay(alignment: .top) {
            if kind == .mine {
                Rectangle()
                    .fill(WordPackDetailPalette.border)
                    .frame(height: 1)
            }
        }
    }

    private var addWordButton: some View {
        Button {
            showGuide("단어 추가")
        } label: {
            HStack(spacing: 8) {
                Image("WordPackDetailAddIcon")
                    .resizable()
                    .frame(width: 18, height: 18)
                    .accessibilityHidden(true)

                Text("단어 추가")
                    .font(.system(size: 15, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(WordPackDetailPalette.ink)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 48)
            .background(WordPackDetailPalette.control, in: RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .accessibilityHint("단어 추가 기능 안내를 표시합니다.")
    }

    private func update(_ word: WordPackDetailWord, english: String, meaning: String) {
        guard let index = words.firstIndex(where: { $0.id == word.id }) else { return }
        words[index].english = english
        words[index].meaning = meaning
    }

    private func showGuide(_ title: String) {
        noticeTitle = title
        showsNotice = true
    }
}

private struct WordPackDetailSpeakerIcon: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Image("WordPackDetailSpeakerBodyIcon")
                .resizable()
                .frame(width: 10.83, height: 14.25)
                .offset(x: 0.59, y: 1.87)

            Image("WordPackDetailSpeakerWaveIcon")
                .resizable()
                .frame(width: 4.845, height: 9.75)
                .offset(x: 12.58, y: 4.16)
        }
        .frame(width: 18, height: 18, alignment: .topLeading)
    }
}

private enum WordPackDetailFilter: String, CaseIterable, Identifiable {
    case all = "전체"
    case new = "새 단어"
    case learning = "학습 중"
    case mastered = "암기 완료"
    case favorites = "즐겨찾기"

    var id: Self { self }
    var title: String { rawValue }

    var count: Int {
        switch self {
        case .all: 24
        case .new: 9
        case .learning: 10
        case .mastered: 5
        case .favorites: 3
        }
    }

    var status: WordPackDetailStatus? {
        switch self {
        case .new: .new
        case .learning: .learning
        case .mastered: .mastered
        case .all, .favorites: nil
        }
    }
}

private enum WordPackDetailStatus: String {
    case new = "새 단어"
    case learning = "학습 중"
    case mastered = "암기 완료"

    var color: Color {
        switch self {
        case .new: WordPackDetailPalette.new
        case .learning: WordPackDetailPalette.learning
        case .mastered: WordPackDetailPalette.lime
        }
    }
}

private struct WordPackDetailWord: Identifiable {
    let id = UUID()
    var english: String
    var meaning: String
    let status: WordPackDetailStatus
    var isFavorite = false

    static let samples: [WordPackDetailWord] = [
        .init(english: "abandon", meaning: "버리다, 포기하다", status: .mastered),
        .init(english: "accurate", meaning: "정확한", status: .learning),
        .init(english: "achieve", meaning: "성취하다, 이루다", status: .learning, isFavorite: true),
        .init(english: "adapt", meaning: "적응하다, 각색하다", status: .learning),
        .init(english: "adequate", meaning: "충분한, 적절한", status: .learning),
        .init(english: "analyze", meaning: "분석하다", status: .mastered),
        .init(english: "anticipate", meaning: "예상하다, 기대하다", status: .learning),
        .init(english: "apparent", meaning: "명백한, 겉보기의", status: .learning),
        .init(english: "assume", meaning: "가정하다, 떠맡다", status: .new),
        .init(english: "attempt", meaning: "시도하다, 시도", status: .learning, isFavorite: true),
        .init(english: "benefit", meaning: "이익, 혜택을 주다", status: .mastered),
        .init(english: "capable", meaning: "~할 수 있는, 유능한", status: .new),
        .init(english: "consequence", meaning: "결과, 중요성", status: .learning),
        .init(english: "consistent", meaning: "일관된, 한결같은", status: .new),
        .init(english: "contribute", meaning: "기여하다, 기부하다", status: .new),
        .init(english: "crucial", meaning: "결정적인, 중대한", status: .mastered, isFavorite: true),
        .init(english: "decline", meaning: "감소하다, 거절하다", status: .new),
        .init(english: "distinguish", meaning: "구별하다", status: .new),
        .init(english: "efficient", meaning: "효율적인", status: .learning),
        .init(english: "emerge", meaning: "나타나다, 드러나다", status: .new),
        .init(english: "essential", meaning: "필수적인, 본질적인", status: .mastered),
        .init(english: "evaluate", meaning: "평가하다", status: .learning),
        .init(english: "flexible", meaning: "유연한, 융통성 있는", status: .new),
        .init(english: "generate", meaning: "생성하다, 만들어 내다", status: .new)
    ]
}

private enum WordPackDetailPalette {
    static let ink = Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
    static let buttonInk = Color(red: 11 / 255, green: 12 / 255, blue: 14 / 255)
    static let description = Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
    static let muted = Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255)
    static let lime = Color(red: 182 / 255, green: 224 / 255, blue: 42 / 255)
    static let card = Color(red: 248 / 255, green: 249 / 255, blue: 250 / 255)
    static let control = Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255)
    static let switchTrack = Color(red: 230 / 255, green: 232 / 255, blue: 235 / 255)
    static let border = Color(red: 229 / 255, green: 231 / 255, blue: 234 / 255)
    static let new = Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255)
    static let learning = Color(red: 212 / 255, green: 133 / 255, blue: 0)
    static let unread = Color(red: 240 / 255, green: 62 / 255, blue: 62 / 255)
}

#Preview("단어팩 조회") {
    StudentWordPackDetailView()
}
