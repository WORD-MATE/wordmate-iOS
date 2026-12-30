import SwiftUI

struct TeacherMainView: View {
    @State private var showsClassSelect = false
    @State private var openedClass: TeacherClass?
    @State private var notice: String?

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Image("TeacherLogo").accessibilityLabel("wordmate")
                Spacer()
                Button { notice = "알림" } label: { StudentNotificationBell() }
                    .buttonStyle(.plain)
                    .accessibilityLabel("알림")
            }
            .padding(.horizontal, 20)
            .frame(height: 56)

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    TeacherGreeting { notice = "교사용 대결방 만들기" }
                        .padding(.top, 4)

                    classes
                        .padding(.top, 32)

                    missedWords
                        .padding(.top, 24)

                    TeacherSentenceCard { notice = "오늘의 문장" }
                        .padding(.top, 32)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            TeacherBottomBar(selectedTab: "홈", onSelect: selectTab)
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
        .fullScreenCover(item: $openedClass) { teacherClass in
            TeacherDashboardView(teacherClass: teacherClass)
        }
        .fullScreenCover(isPresented: $showsClassSelect) {
            TeacherClassSelectView(selection: Set(TeacherClass.assigned)) { showsClassSelect = false }
        }
    }

    private var classes: some View {
        VStack(spacing: 14) {
            HStack(alignment: .bottom) {
                TeacherSectionTitle(title: "담당 반", detail: "이번 주 · 11월 2일 ~ 8일")
                Spacer(minLength: 8)
                TeacherTextLink(title: "반 바꾸기") { showsClassSelect = true }
            }

            VStack(spacing: 12) {
                ForEach(TeacherClassSummary.samples) { summary in
                    TeacherClassCard(summary: summary) { openedClass = summary.teacherClass }
                }
            }
        }
    }

    private var missedWords: some View {
        VStack(alignment: .leading, spacing: 14) {
            TeacherSectionTitle(title: "많이 틀린 단어", detail: "이번 주 담당 반 전체")

            TeacherMissedWords(words: TeacherMissedWord.samples, rateSuffix: " 오답")
                .padding(.horizontal, 21)
                .padding(.vertical, 7)
                .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
    }

    private func selectTab(_ tab: String) {
        switch tab {
        case "홈": break
        case "학급": openedClass = TeacherClass.assigned.first
        default: notice = tab
        }
    }
}

#Preview("교사 메인 · 932:22151") {
    TeacherMainView()
}
