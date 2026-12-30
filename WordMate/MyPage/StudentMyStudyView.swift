import SwiftUI

struct StudentMyStudyView: View {
    @State private var showsRecord = false
    @State private var showsDailySentence = false
    @State private var showsWrongNote = false
    @State private var notice: String?

    var body: some View {
        StudentMySubpage(title: "학습", notice: $notice) {
            StudentMenuLink(title: "학습 기록·통계", icon: .init(name: "MenuStudyIcon")) {
                showsRecord = true
            }
            StudentMenuLink(title: "오답노트", icon: .init(name: "MenuNoteIcon", x: 1.833, y: 1.833), value: "7개") {
                showsWrongNote = true
            }
            StudentMenuLink(
                title: "오늘의 문장", icon: .init(name: "MenuSunIcon", x: 0.293, y: 0.297), showsDivider: false
            ) {
                showsDailySentence = true
            }
        }
        .fullScreenCover(isPresented: $showsRecord) {
            StudentStudyRecordView()
        }
        .fullScreenCover(isPresented: $showsDailySentence) {
            StudentDailySentenceView()
        }
        .fullScreenCover(isPresented: $showsWrongNote) {
            StudentWrongNoteView()
        }
    }
}

#Preview("학습 · 830:17844") {
    StudentMyStudyView()
}
