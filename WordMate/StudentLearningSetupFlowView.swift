import SwiftUI

struct StudentLearningSetupFlowView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var page: LearningSetupPage
    @State private var selectedMode: LearningMode = .multipleChoice
    @State private var selectedDirection: LearningDirection = .englishToMeaning
    @State private var selectedQuestionCount: LearningQuestionCount = .ten
    @State private var shufflesQuestions = true
    @State private var activeMode: LearningMode?
    @State private var noticeTitle = ""
    @State private var showsNotice = false

    init(initialPage: LearningSetupPage = .mode) {
        _page = State(initialValue: initialPage)
    }

    var body: some View {
        switch activeMode {
        case .flashcards:
            StudentFlashcardView(onQuit: { activeMode = nil })
        case .typedAnswer:
            StudentTypedAnswerView(onQuit: { activeMode = nil })
        default:
            setupContent
        }
    }

    private var setupContent: some View {
        VStack(spacing: 0) {
            header

            Text(subtitle)
                .font(.system(size: 14, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(LearningSetupPalette.secondary)
                .frame(maxWidth: .infinity, minHeight: 25, alignment: .leading)
                .padding(.horizontal, 20)

            ScrollView {
                Group {
                    if page == .mode {
                        modeContent
                    } else {
                        questionOptionsContent
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 24)
            }
            .scrollIndicators(.hidden)

            primaryAction
            StudentMainBottomBar(onAction: showNotice, selectedTab: "")
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .foregroundStyle(LearningSetupPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert(noticeTitle, isPresented: $showsNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text(page == .options ? "학습 진행 화면은 다음 작업에서 연결됩니다." : "아직 연결되지 않은 기능이에요.")
        }
    }

    private var subtitle: String {
        if page == .mode {
            "수능 필수 영단어 Day 12 · 24단어"
        } else {
            "수능 필수 영단어 Day 12 · \(selectedMode.title)"
        }
    }

    private var header: some View {
        HStack(spacing: 4) {
            Button(action: goBack) {
                Image("LearningBackIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 32, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("뒤로")

            Text("학습 설정")
                .font(.system(size: 17, weight: .bold))
                .tracking(-0.15)
                .accessibilityAddTraits(.isHeader)

            Spacer(minLength: 0)

            Button {
                showNotice("알림")
            } label: {
                Image("LearningBellIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
                    .overlay(alignment: .topTrailing) {
                        Circle()
                            .fill(LearningSetupPalette.unread)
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
        .padding(.horizontal, 20)
        .frame(height: 56)
        .background(Color.white.opacity(0.88))
    }

    private var modeContent: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionHeading("학습 방식")
            VStack(spacing: 12) {
                ForEach(LearningMode.allCases) { mode in
                    modeCard(mode)
                }
            }
        }
    }

    private func modeCard(_ mode: LearningMode) -> some View {
        let isSelected = selectedMode == mode

        return Button {
            selectedMode = mode
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                HStack(alignment: .top) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(LearningSetupPalette.iconBackground)
                            .frame(width: 40, height: 40)
                        modeIcon(mode)
                            .frame(width: 24, height: 24)
                    }

                    Spacer()

                    selectionMark(isSelected)
                        .padding(.top, 1)
                }
                .frame(height: 48, alignment: .top)

                Text(mode.title)
                    .font(.system(size: 16, weight: .bold))
                    .tracking(-0.15)
                    .lineLimit(1)

                Text(mode.description)
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(LearningSetupPalette.secondary)
                    .lineLimit(1)

                Text(mode.reward)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(LearningSetupPalette.muted)
                    .padding(.top, 6)
            }
            .padding(16)
            .frame(maxWidth: .infinity, minHeight: 162.5, alignment: .leading)
            .background(
                isSelected ? LearningSetupPalette.selectedCard : LearningSetupPalette.card,
                in: RoundedRectangle(cornerRadius: 8)
            )
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(mode.title), \(mode.description), \(mode.reward)")
        .accessibilityValue(isSelected ? "선택됨" : "선택 안 됨")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    @ViewBuilder
    private func modeIcon(_ mode: LearningMode) -> some View {
        switch mode {
        case .flashcards:
            ZStack(alignment: .topLeading) {
                Image("LearningFlashcardVector")
                    .resizable()
                    .frame(width: 8.45, height: 15.02)
                    .offset(x: 10.26, y: 6.11)
                Image("LearningFlashcardDetail")
                    .resizable()
                    .frame(width: 11.63, height: 17.06)
                    .offset(x: 5.44, y: 1.92)
                Image("LearningFlashcardMark")
                    .resizable()
                    .frame(width: 1.59, height: 1.98)
                    .offset(x: 13.70, y: 9.39)
            }
            .frame(width: 24, height: 24, alignment: .topLeading)
        case .multipleChoice:
            Image("LearningChoiceIcon")
                .resizable()
                .frame(width: 22.2, height: 22.34)
        case .typedAnswer:
            Image("LearningDirectInputIcon")
                .resizable()
                .frame(width: 21.59, height: 21.59)
        }
    }

    private func selectionMark(_ isSelected: Bool) -> some View {
        ZStack {
            Circle()
                .fill(isSelected ? LearningSetupPalette.lime : Color.clear)
            Circle()
                .strokeBorder(isSelected ? LearningSetupPalette.lime : LearningSetupPalette.radioBorder, lineWidth: 1.5)
            if isSelected {
                Image("LearningCheckIcon")
                    .resizable()
                    .frame(width: 14, height: 14)
            }
        }
        .frame(width: 22, height: 22)
        .accessibilityHidden(true)
    }

    private var questionOptionsContent: some View {
        VStack(alignment: .leading, spacing: 28) {
            VStack(alignment: .leading, spacing: 10) {
                sectionHeading("출제 방향")
                HStack(spacing: 2) {
                    ForEach(LearningDirection.allCases) { direction in
                        segmentedOption(direction.title, isSelected: selectedDirection == direction) {
                            selectedDirection = direction
                        }
                    }
                }
                .padding(3)
                .background(LearningSetupPalette.selectedCard, in: RoundedRectangle(cornerRadius: 6))
                .fixedSize(horizontal: true, vertical: false)
            }

            VStack(alignment: .leading, spacing: 10) {
                sectionHeading("문항 수")
                HStack(spacing: 2) {
                    ForEach(LearningQuestionCount.allCases) { count in
                        segmentedOption(count.title, isSelected: selectedQuestionCount == count) {
                            selectedQuestionCount = count
                        }
                    }
                }
                .padding(3)
                .background(LearningSetupPalette.selectedCard, in: RoundedRectangle(cornerRadius: 6))
                .fixedSize(horizontal: true, vertical: false)
            }

            shuffleCard
        }
    }

    private func segmentedOption(_ title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(isSelected ? LearningSetupPalette.ink : LearningSetupPalette.muted)
                .lineLimit(1)
                .padding(.horizontal, 14)
                .frame(height: 32)
                .background {
                    if isSelected {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.22), radius: 1, x: 0, y: 1)
                    }
                }
                .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityValue(isSelected ? "선택됨" : "선택 안 됨")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var shuffleCard: some View {
        HStack {
            VStack(alignment: .leading, spacing: 0) {
                Text("순서 섞기")
                    .font(.system(size: 15, weight: .bold))
                    .tracking(-0.15)
                    .frame(height: 22.5, alignment: .topLeading)
                Text("끄면 단어팩 순서대로 나와요")
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(LearningSetupPalette.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 8)

            Button {
                shufflesQuestions.toggle()
            } label: {
                ZStack(alignment: shufflesQuestions ? .trailing : .leading) {
                    Capsule()
                        .fill(shufflesQuestions ? LearningSetupPalette.lime : LearningSetupPalette.radioBorder)
                        .frame(width: 44, height: 26)
                    Circle()
                        .fill(Color.white)
                        .frame(width: 20, height: 20)
                        .padding(.horizontal, 3)
                }
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("순서 섞기")
            .accessibilityValue(shufflesQuestions ? "켬" : "끔")
            .accessibilityHint("문제 순서를 섞거나 단어팩 순서를 따릅니다.")
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(LearningSetupPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var primaryAction: some View {
        Button {
            if page == .mode {
                withAnimation(.easeInOut(duration: 0.18)) {
                    page = .options
                }
            } else {
                startLearning()
            }
        } label: {
            Text(page == .mode ? "다음" : "\(selectedQuestionCount.startLabel) 시작하기")
                .font(.system(size: 15, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(LearningSetupPalette.ink)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(LearningSetupPalette.lime, in: RoundedRectangle(cornerRadius: 6))
                .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 20)
        .frame(height: 73)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(LearningSetupPalette.separator)
                .frame(height: 1)
        }
        .accessibilityHint(page == .mode ? "출제 옵션을 선택하는 화면으로 이동합니다." : "현재 선택값으로 학습을 시작합니다.")
    }

    private func sectionHeading(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 14, weight: .bold))
            .tracking(-0.15)
            .foregroundStyle(LearningSetupPalette.secondary)
            .frame(maxWidth: .infinity, minHeight: 21, alignment: .leading)
            .accessibilityAddTraits(.isHeader)
    }

    private func goBack() {
        if page == .options {
            withAnimation(.easeInOut(duration: 0.18)) {
                page = .mode
            }
        } else {
            dismiss()
        }
    }

    private func startLearning() {
        switch selectedMode {
        case .flashcards, .typedAnswer:
            activeMode = selectedMode
        case .multipleChoice:
            showNotice("학습 시작")
        }
    }

    private func showNotice(_ title: String) {
        noticeTitle = title
        showsNotice = true
    }
}

enum LearningSetupPage {
    case mode
    case options
}

private enum LearningMode: String, CaseIterable, Identifiable {
    case flashcards
    case multipleChoice
    case typedAnswer

    var id: String { rawValue }

    var title: String {
        switch self {
        case .flashcards: "플래시카드"
        case .multipleChoice: "4지선다"
        case .typedAnswer: "직접 입력"
        }
    }

    var description: String {
        switch self {
        case .flashcards: "뒤집어 보며 알아요·몰라요로 나눠요"
        case .multipleChoice: "보기 4개 중에서 정답을 골라요"
        case .typedAnswer: "정답을 직접 써서 맞혀요"
        }
    }

    var reward: String {
        switch self {
        case .flashcards: "XP 없음 · 훑어보기용"
        case .multipleChoice: "정답당 +1 XP"
        case .typedAnswer: "정답당 +2 XP"
        }
    }
}

private enum LearningDirection: String, CaseIterable, Identifiable {
    case englishToMeaning
    case meaningToEnglish

    var id: String { rawValue }
    var title: String {
        switch self {
        case .englishToMeaning: "영어 보고 뜻 맞히기"
        case .meaningToEnglish: "뜻 보고 영어 맞히기"
        }
    }
}

private enum LearningQuestionCount: String, CaseIterable, Identifiable {
    case ten
    case twenty
    case all

    var id: String { rawValue }
    var title: String {
        switch self {
        case .ten: "10문항"
        case .twenty: "20문항"
        case .all: "전체 24"
        }
    }

    var startLabel: String {
        switch self {
        case .ten: "10문항"
        case .twenty: "20문항"
        case .all: "전체 24문항"
        }
    }
}

private enum LearningSetupPalette {
    static let ink = Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
    static let secondary = Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
    static let muted = Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255)
    static let card = Color(red: 248 / 255, green: 249 / 255, blue: 250 / 255)
    static let selectedCard = Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255)
    static let iconBackground = Color(red: 232 / 255, green: 233 / 255, blue: 234 / 255)
    static let radioBorder = Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255)
    static let lime = Color(red: 182 / 255, green: 224 / 255, blue: 42 / 255)
    static let unread = Color(red: 240 / 255, green: 62 / 255, blue: 62 / 255)
    static let separator = Color(red: 229 / 255, green: 231 / 255, blue: 234 / 255)
}

#Preview("학습 방식") {
    StudentLearningSetupFlowView()
}

#Preview("출제 옵션") {
    StudentLearningSetupFlowView(initialPage: .options)
}
