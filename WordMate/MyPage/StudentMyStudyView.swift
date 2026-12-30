import SwiftUI

struct StudentMyStudyView: View {
    @State private var notice: String?

    var body: some View {
        StudentMySubpage(title: "학습", notice: $notice) {
            StudentMenuLink(title: "학습 기록·통계", icon: .init(name: "MenuStudyIcon")) {
                notice = "학습 기록·통계"
            }
            StudentMenuLink(title: "오답노트", icon: .init(name: "MenuNoteIcon", x: 1.833, y: 1.833), value: "7개") {
                notice = "오답노트"
            }
            StudentMenuLink(
                title: "오늘의 문장", icon: .init(name: "MenuSunIcon", x: 0.293, y: 0.297), showsDivider: false
            ) {
                notice = "오늘의 문장"
            }
        }
    }
}

#Preview("학습 · 830:17844") {
    StudentMyStudyView()
}
