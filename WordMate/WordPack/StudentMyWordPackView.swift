
import SwiftUI

// TEMP: The Figma frame uses Pretendard, but this project has no bundled Pretendard font.
// Use the project's current system-font approach until the font asset is available.
struct StudentMyWordPackView: View {
    @State private var noticeTitle = ""
    @State private var showsNotice = false
    @State private var showsNotifications = false
    @State private var showsWordPackAdd = false
    @State private var showsWordPackDetail = false

    private let wordPacks = [
        MyWordPackSample(
            wordCount: 18,
            status: "공유 중",
            title: "중간고사 대비",
            description: "수행평가 전에 다시 볼 것",
            progress: 0.61
        ),
        MyWordPackSample(
            wordCount: 9,
            title: "헷갈리는 단어 모음",
            description: "설명 없음",
            progress: 0.33
        )
    ]

    var body: some View {
        ZStack(alignment: .top) {
            VStack(spacing: 0) {
                header

                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        segments
                            .padding(.top, 16)

                        VStack(spacing: 12) {
                            searchField
                            newWordPackButton
                        }
                        .padding(.top, 20)

                        VStack(spacing: 12) {
                            ForEach(wordPacks) { pack in
                                wordPackCard(pack)
                            }
                        }
                        .padding(.top, 20)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 96)
                }
                .scrollIndicators(.hidden)

                StudentMainBottomBar(onAction: showNotice, selectedTab: "단어팩")
            }

            if showsNotifications {
                StudentNotificationOverlay(onAction: showNotice)
                    .padding(.horizontal, 20)
                    .padding(.top, 56)
                    .transition(.opacity.combined(with: .move(edge: .top)))
                    .zIndex(1)
            }
        }
        // Keep the header and content below iPhone's status-bar safe area.
        // Extend only the bottom edge so this screen's tab bar reaches the
        // frame's bottom without changing the shared bar or other screens.
        .ignoresSafeArea(.container, edges: .bottom)
        .foregroundStyle(MyWordPackPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .fullScreenCover(isPresented: $showsWordPackAdd) {
            StudentWordPackAddView()
        }
        .fullScreenCover(isPresented: $showsWordPackDetail) {
            StudentWordPackDetailView()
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
                            .fill(MyWordPackPalette.unread)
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
            segment("기본 단어팩", selected: false)
            segment("내 단어팩", selected: true)
        }
        .padding(3)
        .background(MyWordPackPalette.controlBackground, in: RoundedRectangle(cornerRadius: 6))
    }

    private func segment(_ title: String, selected: Bool) -> some View {
        StudentMainNoticeButton(title: title, onAction: showNotice) {
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(selected ? MyWordPackPalette.ink : MyWordPackPalette.muted)
                .frame(maxWidth: .infinity)
                .frame(height: 32)
                .background {
                    if selected {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.18), radius: 1, x: 0, y: 1)
                    }
                }
                .contentShape(Rectangle())
        }
    }

    private var searchField: some View {
        StudentMainNoticeButton(title: "검색", onAction: showNotice) {
            HStack(spacing: 12) {
                Image("MyWordPackSearchIcon")
                    .resizable()
                    .frame(width: 15.14, height: 15.13)
                    .accessibilityHidden(true)

                Text("단어팩 이름으로 검색")
                    .font(.system(size: 15, weight: .regular))
                    .foregroundStyle(MyWordPackPalette.muted)

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 14)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(MyWordPackPalette.controlBackground, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .accessibilityHint("검색 기능 안내를 표시합니다.")
    }

    private var newWordPackButton: some View {
        Button {
            showsWordPackAdd = true
        } label: {
            HStack(spacing: 8) {
                Image("MyWordPackPlusIcon")
                    .resizable()
                    .frame(width: 16, height: 16)
                    .accessibilityHidden(true)

                Text("새 단어팩")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(MyWordPackPalette.ink)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 36)
            .background(MyWordPackPalette.lime, in: RoundedRectangle(cornerRadius: 4))
            .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("새 단어팩")
        .accessibilityHint("단어 추가 화면을 엽니다.")
    }

    private func wordPackCard(_ pack: MyWordPackSample) -> some View {
        Button {
            if pack.title == "중간고사 대비" {
                showsWordPackDetail = true
            } else {
                showNotice(pack.title)
            }
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 4) {
                    badge("\(pack.wordCount)단어", background: MyWordPackPalette.badgeBackground, foreground: MyWordPackPalette.badgeText)

                    if let status = pack.status {
                        badge(status, background: MyWordPackPalette.lime, foreground: MyWordPackPalette.ink)
                    }

                    Spacer(minLength: 0)
                }

                Text(pack.title)
                    .font(.system(size: 16, weight: .heavy))
                    .tracking(-0.32)
                    .foregroundStyle(MyWordPackPalette.ink)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                    .padding(.top, 4)

                Text(pack.description)
                    .font(.system(size: 13, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(MyWordPackPalette.description)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)

                HStack(spacing: 10) {
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(MyWordPackPalette.progressTrack)
                            Capsule()
                                .fill(MyWordPackPalette.lime)
                                .frame(width: geometry.size.width * pack.progress)
                        }
                    }
                    .frame(height: 4)

                    Text("\(Int(pack.progress * 100))%")
                        .font(.system(size: 12, weight: .regular))
                        .tracking(-0.15)
                        .foregroundStyle(MyWordPackPalette.muted)
                        .monospacedDigit()
                }
                .frame(height: 26)
                .padding(.top, 4)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("학습 진행률 \(Int(pack.progress * 100))퍼센트")
            }
            .padding(16)
            .frame(maxWidth: .infinity)
            .frame(height: 142, alignment: .topLeading)
            .background(MyWordPackPalette.card, in: RoundedRectangle(cornerRadius: 8))
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(pack.title)
        .accessibilityHint(pack.title == "중간고사 대비" ? "단어 목록 화면을 엽니다." : "단어팩 기능 안내를 표시합니다.")
    }

    private func badge(_ title: String, background: Color, foreground: Color) -> some View {
        Text(title)
            .font(.system(size: 12, weight: .semibold))
            .tracking(-0.15)
            .foregroundStyle(foreground)
            .padding(.horizontal, 7)
            .frame(height: 22)
            .background(background, in: RoundedRectangle(cornerRadius: 2))
            .fixedSize()
    }

    private func showNotice(_ title: String) {
        noticeTitle = title
        showsNotice = true
    }
}

private struct MyWordPackSample: Identifiable {
    let id = UUID()
    let wordCount: Int
    var status: String?
    let title: String
    let description: String
    let progress: Double
}

private enum MyWordPackPalette {
    static let ink = Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
    static let muted = Color(red: 115 / 255, green: 122 / 255, blue: 131 / 255)
    static let description = Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
    static let lime = Color(red: 182 / 255, green: 224 / 255, blue: 42 / 255)
    static let card = Color(red: 248 / 255, green: 249 / 255, blue: 250 / 255)
    static let controlBackground = Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255)
    static let badgeBackground = Color(red: 230 / 255, green: 232 / 255, blue: 235 / 255)
    static let badgeText = Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
    static let progressTrack = Color(red: 230 / 255, green: 232 / 255, blue: 235 / 255)
    static let unread = Color(red: 240 / 255, green: 62 / 255, blue: 62 / 255)
}

#Preview("단어팩 내 단어팩") {
    StudentMyWordPackView()
}
