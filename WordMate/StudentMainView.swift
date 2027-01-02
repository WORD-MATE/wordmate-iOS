import SwiftUI

struct StudentMainView: View {
    @State private var noticeTitle = ""
    @State private var showsNotice = false
    @State private var showsNotifications: Bool
    @State private var showsWrongNote = false

    init(initiallyShowsNotifications: Bool = false) {
        _showsNotifications = State(initialValue: initiallyShowsNotifications)
    }

    var body: some View {
        Group {
            if showsWrongNote {
                StudentWrongNoteView(
                    onBack: { showsWrongNote = false },
                    onAction: showNotice
                )
            } else {
                ZStack(alignment: .top) {
                    VStack(spacing: 0) {
                        header

                        ScrollView {
                            VStack(spacing: 0) {
                                StudentMainHero(onAction: showNotice)
                                StudentMainStatusCards()
                                    .padding(.top, 8)
                                StudentMainLearningSections(
                                    onAction: showNotice,
                                    onWrongNote: { showsWrongNote = true }
                                )
                                .padding(.top, 28)
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 4)
                            .padding(.bottom, 29)
                        }
                        .scrollIndicators(.hidden)

                        StudentMainBottomBar(onAction: showNotice)
                    }
                    .ignoresSafeArea(.container, edges: .bottom)

                    if showsNotifications {
                        StudentNotificationOverlay(onAction: showNotice)
                            .padding(.horizontal, 20)
                            .padding(.top, 60)
                            .transition(.opacity.combined(with: .move(edge: .top)))
                            .zIndex(1)
                    }
                }
            }
        }
        .foregroundStyle(StudentPalette.ink)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert(noticeTitle, isPresented: $showsNotice) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("이 기능은 아직 연결되지 않았어요.")
        }
    }

    private var header: some View {
        HStack {
            Image("HomeLogo")
                .resizable()
                .frame(width: 121.952, height: 19.11)
                .accessibilityLabel("워드메이트")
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
            .accessibilityHint("알림 오버레이를 표시하거나 닫습니다.")
        }
        .padding(.horizontal, 20)
        .frame(height: 56)
        .background(.white)
    }

    private func showNotice(_ title: String) {
        noticeTitle = title
        showsNotice = true
    }
}

enum StudentMainPalette {
    static let ink = Color(red: 20 / 255, green: 22 / 255, blue: 26 / 255)
    static let muted = Color(red: 111 / 255, green: 118 / 255, blue: 128 / 255)
    static let lime = Color(red: 182 / 255, green: 224 / 255, blue: 42 / 255)
    static let card = Color(red: 247 / 255, green: 248 / 255, blue: 250 / 255)
}

#Preview {
    StudentMainView()
}

#Preview("알림 오버레이") {
    ZStack(alignment: .top) {
        StudentMainView()

        StudentNotificationOverlay(onAction: { _ in })
            .padding(.horizontal, 20)
            .padding(.top, 60)
    }
}
