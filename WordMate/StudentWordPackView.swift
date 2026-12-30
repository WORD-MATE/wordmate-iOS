import SwiftUI

struct StudentWordPackView: View {
    @State private var searchText: String
    @State private var noticeTitle = ""
    @State private var showsNotice = false
    @State private var showsNotifications = false
    @State private var showsWordPackDetail = false

    private let filters = ["전체", "수능", "교과서", "IT", "토익"]
    private let wordPacks = [
        WordPackSample(
            wordCount: 24,
            title: "수능 필수 영단어 Day 12",
            description: "고2 수준 핵심 어휘 24개",
            progress: 0.58
        ),
        WordPackSample(
            wordCount: 32,
            completionLabel: "완료",
            title: "교과서 2학년 3단원",
            description: "Lesson 3. The Power of Habits",
            progress: 1
        ),
        WordPackSample(
            wordCount: 40,
            title: "IT 기술 영어",
            description: "개발 문서에 자주 나오는 단어",
            progress: 0.15
        ),
        WordPackSample(
            wordCount: 50,
            title: "토익 빈출 동사",
            description: "Part 5·6 자주 나오는 동사",
            progress: nil
        )
    ]

    init(initialSearchText: String = "") {
        _searchText = State(initialValue: initialSearchText)
    }

    private var visibleWordPacks: [WordPackSample] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return wordPacks }
        return wordPacks.filter { $0.title.localizedCaseInsensitiveContains(query) }
    }

    var body: some View {
        ZStack(alignment: .top) {
            VStack(spacing: 0) {
                header

                ScrollView {
                    VStack(spacing: 12) {
                        segments
                            .padding(.bottom, 8)
                        searchField
                        filterOptions

                        if visibleWordPacks.isEmpty {
                            emptySearchResult
                        } else {
                            VStack(spacing: 14) {
                                ForEach(visibleWordPacks) { pack in
                                    packCard(pack)
                                }
                            }
                            .padding(.top, 2)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 20)
                }
                .scrollIndicators(.hidden)

                StudentMainBottomBar(onAction: showNotice, selectedTab: "단어팩")
            }

            if showsNotifications {
                StudentNotificationOverlay(onAction: showNotice)
                    .padding(.horizontal, 20)
                    .padding(.top, 52)
                    .transition(.opacity.combined(with: .move(edge: .top)))
                    .zIndex(1)
            }
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .foregroundStyle(StudentMainPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .fullScreenCover(isPresented: $showsWordPackDetail) {
            StudentWordPackDetailView(kind: .basic)
        }
        .alert(noticeTitle, isPresented: $showsNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("이 기능은 아직 연결되지 않았어요.")
        }
    }

    private var header: some View {
        HStack {
            Text("단어팩")
                .font(.system(size: 17, weight: .bold))
                .tracking(-0.15)
                .accessibilityAddTraits(.isHeader)

            Spacer()

            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    showsNotifications.toggle()
                }
            } label: {
                Image("MyWordPackBellIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
                    .overlay(alignment: .topTrailing) {
                        Circle()
                            .fill(WordPackPalette.unread)
                            .frame(width: 8, height: 8)
                            .overlay(Circle().stroke(Color.white, lineWidth: 2))
                            .padding(.top, 8)
                            .padding(.trailing, 9)
                    }
            }
            .buttonStyle(.plain)
            .accessibilityLabel("알림")
            .accessibilityValue(showsNotifications ? "열림" : "닫힘")
            .accessibilityHint("알림 오버레이를 표시하거나 닫습니다.")
        }
        .padding(.horizontal, 20)
        .frame(height: 56)
        .background(Color.white)
    }

    private var segments: some View {
        HStack(spacing: 2) {
            segment("기본 단어팩", selected: true)
            segment("내 단어팩", selected: false)
        }
        .padding(3)
        .background(WordPackPalette.controlBackground, in: RoundedRectangle(cornerRadius: 6))
    }

    private func segment(_ title: String, selected: Bool) -> some View {
        StudentMainNoticeButton(title: title, onAction: showNotice) {
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(selected ? WordPackPalette.selectedFilter : WordPackPalette.placeholder)
                .frame(maxWidth: .infinity)
                .frame(height: 32)
                .background {
                    if selected {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.25), radius: 1, x: 0, y: 1)
                    }
                }
                .contentShape(Rectangle())
        }
    }

    private var searchField: some View {
        HStack(spacing: 12) {
            Image("MyWordPackSearchIcon")
                .resizable()
                .frame(width: 15.14, height: 15.134)
                .frame(width: 18, height: 18)
                .accessibilityHidden(true)

            TextField(
                "",
                text: $searchText,
                prompt: Text("단어팩 이름으로 검색").foregroundStyle(WordPackPalette.placeholder)
            )
            .font(.system(size: 15, weight: .regular))
            .foregroundStyle(WordPackPalette.selectedFilter)
            .submitLabel(.search)
            .autocorrectionDisabled()
            .accessibilityLabel("단어팩 이름으로 검색")
            .accessibilityIdentifier("wordpack-search-field")
        }
        .padding(.horizontal, 15)
        .frame(height: 50)
        .background(WordPackPalette.controlBackground, in: RoundedRectangle(cornerRadius: 6))
    }

    private var filterOptions: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 6) {
                ForEach(filters, id: \.self) { filter in
                    filterChip(filter, selected: filter == "전체")
                }
            }
        }
        .scrollIndicators(.hidden)
        .contentMargins(.horizontal, 0)
    }

    private func filterChip(_ title: String, selected: Bool) -> some View {
        StudentMainNoticeButton(title: title, onAction: showNotice) {
            ZStack {
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(selected ? .white : WordPackPalette.filterText)
                    .padding(.horizontal, 12)
                    .frame(height: 34)
                    .background(
                        selected ? WordPackPalette.selectedFilter : WordPackPalette.controlBackground,
                        in: RoundedRectangle(cornerRadius: 4)
                    )
            }
            .contentShape(RoundedRectangle(cornerRadius: 4))
        }
    }

    private var emptySearchResult: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(WordPackPalette.selectedFilter.opacity(0.07))
                .frame(width: 56, height: 56)
                .overlay {
                    Image("WordPackEmptySearchIcon")
                        .resizable()
                        .frame(width: 19.833, height: 22.306)
                        .offset(y: -0.28)
                }
                .accessibilityHidden(true)

            Text("검색 결과가 없어요")
                .font(.system(size: 15, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(WordPackPalette.filterText)
                .frame(height: 22.5)
        }
        .padding(.top, 56)
        .padding(.bottom, 48)
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("wordpack-empty-search")
    }

    private func packCard(_ pack: WordPackSample) -> some View {
        StudentMainNoticeButton(title: pack.title, onAction: openWordPack) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 6) {
                    Text("\(pack.wordCount)단어")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(StudentMainPalette.muted)
                        .padding(.horizontal, 7)
                        .frame(height: 22)
                        .background(Color(red: 235 / 255, green: 237 / 255, blue: 240 / 255), in: RoundedRectangle(cornerRadius: 3))

                    if let completionLabel = pack.completionLabel {
                        Text(completionLabel)
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(StudentMainPalette.muted)
                            .padding(.horizontal, 7)
                            .frame(height: 22)
                            .background(Color(red: 235 / 255, green: 237 / 255, blue: 240 / 255), in: RoundedRectangle(cornerRadius: 3))
                    }

                    Spacer(minLength: 0)
                }

                Text(pack.title)
                    .font(.system(size: 16, weight: .bold))
                    .tracking(-0.25)
                    .foregroundStyle(StudentMainPalette.ink)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)

                Text(pack.description)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(StudentMainPalette.muted)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)

                if let progress = pack.progress {
                    HStack(spacing: 8) {
                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                Capsule()
                                    .fill(Color(red: 229 / 255, green: 232 / 255, blue: 235 / 255))
                                Capsule()
                                    .fill(StudentMainPalette.lime)
                                    .frame(width: geometry.size.width * progress)
                            }
                        }
                        .frame(height: 4)

                        Text("\(Int((progress * 100).rounded()))%")
                            .font(.system(size: 11, weight: .regular))
                            .foregroundStyle(StudentMainPalette.muted)
                            .monospacedDigit()
                    }
                    .padding(.top, 6)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("학습 진행률 \(Int((progress * 100).rounded()))퍼센트")
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 18)
            .frame(maxWidth: .infinity, minHeight: 140, alignment: .leading)
            .background(StudentMainPalette.card, in: RoundedRectangle(cornerRadius: 8))
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .accessibilityHint("단어팩 기능 안내를 표시합니다.")
    }

    private func openWordPack(_ title: String) {
        if title == WordPackDetailKind.basic.title {
            showsWordPackDetail = true
        } else {
            showNotice(title)
        }
    }

    private func showNotice(_ title: String) {
        noticeTitle = title
        showsNotice = true
    }
}

private enum WordPackPalette {
    static let controlBackground = Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255)
    static let placeholder = Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255)
    static let filterText = Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
    static let unread = Color(red: 240 / 255, green: 62 / 255, blue: 62 / 255)
    static let selectedFilter = Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
}

private struct WordPackSample: Identifiable {
    let id = UUID()
    let wordCount: Int
    var completionLabel: String?
    let title: String
    let description: String
    let progress: Double?
}

#Preview("단어팩 기본 단어팩") {
    StudentWordPackView()
}

#Preview("검색 결과 없음") {
    StudentWordPackView(initialSearchText: "없음")
}
