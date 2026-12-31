import SwiftUI

struct StudentWordPackAddView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var inputText: String
    @State private var addedEntries: [WordPackEntry] = []
    @State private var showsExamples: Bool
    @State private var showsNotifications = false
    @State private var showsAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""

    init(initialText: String = "", initiallyShowsExamples: Bool = false) {
        _inputText = State(initialValue: initialText)
        _showsExamples = State(initialValue: initiallyShowsExamples)
    }

    private var previewEntries: [WordPackEntry] {
        WordPackEntryParser.parse(inputText)
    }

    private var inputLineCount: Int {
        inputText.components(separatedBy: .newlines)
            .filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
            .count
    }

    private var invalidLineCount: Int {
        max(0, inputLineCount - previewEntries.count)
    }

    var body: some View {
        ZStack(alignment: .top) {
            VStack(spacing: 0) {
                header

                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        bulkInput
                        previewSection
                            .padding(.top, 48)
                    }
                    .padding(.horizontal, 20)
                }
                .scrollIndicators(.hidden)
                .scrollDismissesKeyboard(.interactively)

                StudentMainBottomBar(onAction: showGuide, selectedTab: "단어팩")
            }

            if showsNotifications {
                StudentNotificationOverlay(onAction: showGuide)
                    .padding(.horizontal, 20)
                    .padding(.top, 56)
                    .transition(.opacity.combined(with: .move(edge: .top)))
                    .zIndex(1)
            }
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .foregroundStyle(WordPackAddPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert(alertTitle, isPresented: $showsAlert) {
            Button("확인", role: .cancel) { }
        } message: {
            Text(alertMessage)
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
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .padding(.leading, -8)
            .accessibilityLabel("뒤로")

            Text("단어 추가")
                .font(.system(size: 17, weight: .bold))
                .tracking(-0.15)
                .accessibilityAddTraits(.isHeader)

            Spacer()

            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    showsNotifications.toggle()
                }
            } label: {
                StudentNotificationBell()
            }
            .buttonStyle(.plain)
            .accessibilityLabel("알림")
            .accessibilityValue(showsNotifications ? "열림" : "닫힘")
        }
        .padding(.horizontal, 20)
        .frame(height: 56)
        .background(Color.white.opacity(0.88))
    }

    private var bulkInput: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 7) {
                Group {
                    if inputText.isEmpty {
                        Text("한 줄에 한 단어씩, \n영어와 뜻 사이를 / 나 , 로 나눠 주세요.")
                    } else {
                        Text("한 줄에 한 단어씩, 영어와 뜻 사이를 ")
                            + Text("/").bold()
                            + Text(" 나 ")
                            + Text(",").bold()
                            + Text(" 로 나눠 주세요.")
                    }
                }
                .font(.system(size: 14, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(WordPackAddPalette.description)
                .lineSpacing(4.3)
                .frame(width: 255, alignment: .leading)
                .fixedSize(horizontal: false, vertical: true)

                Button {
                    withAnimation(.easeInOut(duration: 0.18)) {
                        showsExamples.toggle()
                    }
                } label: {
                    HStack(spacing: 8) {
                        Text("예시 보기")
                            .font(.system(size: 13, weight: .bold))
                            .tracking(-0.15)
                        Image("WordPackAddExampleChevronIcon")
                            .resizable()
                            .frame(width: 16, height: 16)
                            .scaleEffect(y: showsExamples ? -1 : 1)
                    }
                    .foregroundStyle(WordPackAddPalette.description)
                    .frame(width: 100, height: 36)
                    .contentShape(RoundedRectangle(cornerRadius: 4))
                }
                .buttonStyle(.plain)
                .accessibilityValue(showsExamples ? "열림" : "닫힘")
                .accessibilityHint("입력 형식 예시를 표시하거나 닫습니다.")
            }
            .frame(height: 42, alignment: .center)

            if showsExamples {
                examplePanel
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }

            inputEditor

            Text("여러 단어 표현도 그대로 입력할 수 있어요. 뜻은 최대 5개.")
                .font(.system(size: 12, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(WordPackAddPalette.muted)
                .frame(height: 18, alignment: .leading)

            importSection
                .padding(.top, 0)
        }
    }

    private var examplePanel: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(["apple / 사과, 능금", "take off / 이륙하다, 벗다", "habit, 습관"], id: \.self) { example in
                Text(example)
                    .frame(height: 25.2)
            }
        }
        .font(.system(size: 14, weight: .regular))
        .tracking(-0.15)
        .foregroundStyle(WordPackAddPalette.description)
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(WordPackAddPalette.controlBackground, in: RoundedRectangle(cornerRadius: 6))
        .accessibilityLabel("입력 예시: apple 슬래시 사과, 능금; take off 슬래시 이륙하다, 벗다; habit 쉼표 습관")
    }

    private var inputEditor: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 6)
                .fill(WordPackAddPalette.controlBackground)

            TextEditor(text: $inputText)
                .font(.system(size: 15, weight: .regular))
                .foregroundStyle(WordPackAddPalette.ink)
                .lineSpacing(7.5)
                .scrollContentBackground(.hidden)
                .padding(.horizontal, 10)
                .padding(.top, 10.5)
                .padding(.bottom, 8)
                .overlay(alignment: .topLeading) {
                    if inputText.isEmpty {
                        Text("영어 / 뜻")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundStyle(WordPackAddPalette.muted)
                            .frame(height: 25.5)
                            .padding(.leading, 15)
                            .padding(.top, 15)
                            .allowsHitTesting(false)
                            .accessibilityHidden(true)
                    }
                }
                .accessibilityLabel("영어 단어와 뜻 입력")
                .accessibilityHint("한 줄에 한 단어씩 입력하고 영어와 뜻을 슬래시 또는 쉼표로 구분합니다.")
        }
        .frame(height: 160)
        .overlay {
            RoundedRectangle(cornerRadius: 6)
                .stroke(Color.clear, lineWidth: 1)
                .allowsHitTesting(false)
        }
    }

    private var importSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Rectangle()
                .fill(WordPackAddPalette.border)
                .frame(height: 1)

            VStack(alignment: .leading, spacing: 8) {
                Text("한꺼번에 가져오기")
                    .font(.system(size: 13, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(WordPackAddPalette.description)
                    .frame(height: 19.5)

                HStack(spacing: 8) {
                    importButton(
                        title: "CSV·엑셀 파일",
                        iconAsset: "WordPackImportFileIcon",
                        iconFrame: CGRect(x: 0.1, y: 2.03, width: 14.01, height: 12.24)
                    )
                    importButton(
                        title: "단어장 사진",
                        iconAsset: "WordPackImportPhotoIcon",
                        iconFrame: CGRect(x: 0.91, y: 1.22, width: 14.17, height: 13.3)
                    )
                }

                Text("첫 칸은 영어, 다음 칸부터 뜻. 사진은 영어와 뜻이 한 줄씩 보이게 찍어 주세요. 5MB·300개까지.")
                    .font(.system(size: 12, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(WordPackAddPalette.muted)
                    .lineSpacing(3.7)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, minHeight: 36, alignment: .leading)
            }
            .padding(.top, 16)
        }
        .padding(.top, 8)
    }

    private func importButton(title: String, iconAsset: String, iconFrame: CGRect) -> some View {
        Button {
            showGuide(title)
        } label: {
            HStack(spacing: 8) {
                Image(iconAsset)
                    .resizable()
                    .frame(width: iconFrame.width, height: iconFrame.height)
                    .offset(x: iconFrame.minX, y: iconFrame.minY)
                    .frame(width: 16, height: 16, alignment: .topLeading)
                    .accessibilityHidden(true)
                Text(title)
                    .font(.system(size: 13, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(WordPackAddPalette.ink)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }
            .padding(.horizontal, 14)
            .frame(height: 36)
            .background(WordPackAddPalette.controlBackground, in: RoundedRectangle(cornerRadius: 4))
            .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityHint("가져오기 기능 안내를 표시합니다.")
    }

    private var previewSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("미리보기")
                    .font(.system(size: 16, weight: .bold))
                    .tracking(-0.15)
                    .foregroundStyle(WordPackAddPalette.ink)

                Spacer()

                Text("\(previewEntries.count)개 추가 가능")
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(WordPackAddPalette.muted)
                    .monospacedDigit()
                    .accessibilityLabel("추가할 수 있는 단어 \(previewEntries.count)개")
            }
            .frame(height: 24)

            if previewEntries.isEmpty {
                Text("입력하면 여기에서 나뉜 결과를 확인할 수 있어요.")
                    .font(.system(size: 14, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(WordPackAddPalette.muted)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                    .frame(height: 21)
                    .padding(.vertical, 20)
            } else {
                ScrollView(.vertical) {
                    LazyVStack(spacing: 0) {
                        ForEach(Array(previewEntries.enumerated()), id: \.element.id) { index, entry in
                            previewRow(entry)
                                .overlay(alignment: .bottom) {
                                    if index < previewEntries.count - 1 {
                                        Rectangle()
                                            .fill(WordPackAddPalette.border)
                                            .frame(height: 1)
                                    }
                                }
                        }
                    }
                }
                .frame(height: 141)
                .scrollIndicators(.hidden)
                .accessibilityLabel("입력 단어 미리보기")
            }

            Button(action: addEntries) {
                Text(previewEntries.isEmpty ? "추가하기" : "\(previewEntries.count)개 추가하기")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(previewEntries.isEmpty ? WordPackAddPalette.muted : WordPackAddPalette.buttonInk)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        previewEntries.isEmpty ? WordPackAddPalette.disabled : WordPackAddPalette.lime,
                        in: RoundedRectangle(cornerRadius: 6)
                    )
                    .contentShape(RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
            .allowsHitTesting(!previewEntries.isEmpty)
            .accessibilityHint(previewEntries.isEmpty ? "입력한 단어가 없습니다." : "단어를 화면 안에 추가합니다.")

            if invalidLineCount > 0 {
                Text("\(invalidLineCount)개 줄은 형식을 확인해 주세요. 영어와 뜻을 / 또는 , 로 나눠 주세요.")
                    .font(.system(size: 11, weight: .regular))
                    .foregroundStyle(WordPackAddPalette.error)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.horizontal, 21)
        .padding(.top, 21)
        .padding(.bottom, 21)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(WordPackAddPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func previewRow(_ entry: WordPackEntry) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(entry.english)
                .font(.system(size: 15, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(WordPackAddPalette.ink)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: 22.5)

            Text(entry.meaningSummary)
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(WordPackAddPalette.description)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: 19.5)
        }
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private func addEntries() {
        let entries = previewEntries
        guard !entries.isEmpty else { return }

        addedEntries.append(contentsOf: entries)
        inputText = ""
        alertTitle = "단어를 추가했어요"
        alertMessage = "\(entries.count)개 단어를 이 화면에 추가했어요."
        showsAlert = true
    }

    private func showGuide(_ title: String) {
        alertTitle = title
        alertMessage = "이 기능은 아직 연결되지 않았어요."
        showsAlert = true
    }
}

private enum WordPackAddPalette {
    static let ink = Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
    static let buttonInk = Color(red: 11 / 255, green: 12 / 255, blue: 14 / 255)
    static let description = Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
    static let muted = Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255)
    static let lime = Color(red: 182 / 255, green: 224 / 255, blue: 42 / 255)
    static let card = Color(red: 248 / 255, green: 249 / 255, blue: 250 / 255)
    static let controlBackground = Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255)
    static let border = Color(red: 229 / 255, green: 231 / 255, blue: 234 / 255)
    static let disabled = Color(red: 230 / 255, green: 232 / 255, blue: 235 / 255)
    static let error = Color(red: 206 / 255, green: 58 / 255, blue: 58 / 255)
}

#Preview("단어 추가 · 601:5108") {
    StudentWordPackAddView(initialText: "영어 / 뜻\n영어1/ 뜻1")
}

#Preview("단어 추가 · 601:8727") {
    StudentWordPackAddView()
}
