import SwiftUI

struct TeacherDashboardView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var className: String
    @State private var period = "주간"
    @State private var filter = TeacherStudent.Filter.all
    @State private var query = ""
    @State private var showsClassSelect = false
    @State private var openedStudent: TeacherStudent?
    @State private var notice: String?

    init(teacherClass: TeacherClass = TeacherClass.assigned[0], openedStudent: TeacherStudent? = nil) {
        _openedStudent = State(initialValue: openedStudent)
        _className = State(initialValue: teacherClass.name)
    }

    private var students: [TeacherStudent] {
        TeacherStudent.samples.filter { $0.matches(filter) && $0.matches(query: query) }
    }

    var body: some View {
        VStack(spacing: 0) {
            topBar

            ScrollView {
                VStack(spacing: 0) {
                    TeacherDashboardControls(className: $className, period: $period) { notice = "대결방 만들기" }

                    TeacherMetrics { filter = .absent }
                        .padding(.top, 20)

                    studentSection
                        .padding(.top, 32)

                    TeacherParticipationChart()
                        .padding(.top, 24)

                    missedWords
                        .padding(.top, 32)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            TeacherBottomBar(selectedTab: "학급", onSelect: selectTab)
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentBottomSheetOverlay(isPresented: openedStudent != nil) {
            if let student = openedStudent {
                TeacherStudentSheet(student: student, className: className) { openedStudent = nil }
            }
        }
        .studentNotice($notice)
        .fullScreenCover(isPresented: $showsClassSelect) {
            TeacherClassSelectView(selection: Set(TeacherClass.assigned)) { showsClassSelect = false }
        }
    }

    private var topBar: some View {
        HStack(spacing: 4) {
            Text("학급")
                .font(.system(size: 17, weight: .bold))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.ink)
                .accessibilityAddTraits(.isHeader)

            Spacer(minLength: 0)

            Button { showsClassSelect = true } label: {
                Image("TeacherGearIcon")
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("담당 반 설정")

            Button { notice = "알림" } label: { StudentNotificationBell() }
                .buttonStyle(.plain)
                .accessibilityLabel("알림")
        }
        .padding(.horizontal, 20)
        .frame(height: 56)
    }

    private var studentSection: some View {
        VStack(alignment: .trailing, spacing: 0) {
            TeacherStudentFilters(filter: $filter, query: $query)

            TeacherStudentTable(students: students, onSelect: open)
                .padding(.top, 12)

            Text("학생을 누르면 자세히 볼 수 있어요")
                .font(.system(size: 12, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 18)
                .padding(.top, 10)
        }
    }

    private var missedWords: some View {
        VStack(alignment: .leading, spacing: 14) {
            TeacherSectionTitle(title: "자주 틀린 단어", detail: "\(className) · 이번 주")
            TeacherMissedWords(words: TeacherMissedWord.samples)
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func open(_ student: TeacherStudent) {
        if student.record == nil {
            notice = "학생 학습 현황"
        } else {
            openedStudent = student
        }
    }

    private func selectTab(_ tab: String) {
        switch tab {
        case "홈": dismiss()
        case "학급": break
        default: notice = tab
        }
    }
}

#Preview("학급 대시보드 · 932:22589") {
    TeacherDashboardView()
}
