import SwiftUI

struct StudentMainLearningSections: View {
    let onAction: (String) -> Void
    let onWrongNote: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 28) {
            todayTasks
            continueLearning
            dailySentence
            VStack(alignment: .leading, spacing: 14) {
                sectionTitle("일일 미션")
                StudentMainMissions(onAction: onAction)
            }
            StudentMainRanking(onAction: onAction)
        }
    }

    private var todayTasks: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("오늘 할 일")
            HStack(spacing: 8) {
                StudentMainNoticeButton(title: "오늘의 복습", onAction: onAction) {
                    taskCard(title: "오늘의 복습", count: 12, icon: "HomeReviewIcon", iconSize: CGSize(width: 20.384, height: 20.4))
                }
                Button(action: onWrongNote) {
                    taskCard(title: "오답노트", count: 7, icon: "WrongAnswersIcon", iconSize: CGSize(width: 24, height: 24))
                }
                .buttonStyle(.plain)
                .accessibilityHint("오답노트를 엽니다.")
            }
        }
    }

    private var continueLearning: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .firstTextBaseline) {
                sectionTitle("이어서 학습")
                Spacer(minLength: 0)
                StudentMainMoreLink(title: "전체 단어팩", onAction: onAction)
            }
            .frame(height: 27)

            StudentMainNoticeButton(title: "수능 필수 영단어 Day 12", onAction: onAction) {
                VStack(spacing: 16) {
                    HStack(spacing: 12) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("수능 필수 영단어 Day 12")
                                .font(.system(size: 18, weight: .heavy))
                                .tracking(-0.36)
                                .foregroundStyle(StudentPalette.ink)
                                .frame(height: 27)
                            Text("기본 단어팩 · 4지선다 · 영→한 · 12번부터")
                                .font(.system(size: 13))
                                .tracking(-0.15)
                                .foregroundStyle(StudentPalette.description)
                                .frame(height: 19.5)
                        }
                        .lineLimit(1)
                        Spacer(minLength: 0)
                        Image("TeacherCardNextIcon")
                            .resizable()
                            .frame(width: 20, height: 20)
                    }

                    HStack(spacing: 12) {
                        StudentMainProgressBar(progress: 14 / 24)
                        (
                            Text("14").bold().foregroundStyle(StudentPalette.ink)
                            + Text(" / 24").foregroundStyle(StudentPalette.muted)
                        )
                        .font(.system(size: 13))
                        .tracking(-0.15)
                        .fixedSize()
                    }
                    .frame(height: 19.5)
                }
                .padding(21)
                .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
            }
            .accessibilityValue("24개 중 14개 완료")
        }
    }

    private var dailySentence: some View {
        StudentMainNoticeButton(title: "오늘의 문장 퀴즈", onAction: onAction) {
            VStack(alignment: .leading, spacing: 0) {
                Text("오늘의 문장 · 11월 8일")
                    .font(.system(size: 13, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.muted)
                    .frame(height: 19.5)

                (
                    Text("Small ")
                    + Text("habits").underline()
                    + Text(", ")
                    + Text("repeated").underline()
                    + Text(" every day,\nquietly ")
                    + Text("shape").underline()
                    + Text(" who we become.")
                )
                .font(.system(size: 19, weight: .heavy))
                .tracking(-0.38)
                .lineSpacing(3.9)
                .multilineTextAlignment(.leading)
                .foregroundStyle(StudentPalette.ink)
                .frame(minHeight: 53.2)
                .padding(.top, 8)

                HStack(spacing: 8) {
                    Text("퀴즈 풀기")
                        .font(.system(size: 13, weight: .bold))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.accentInk)
                    Image("DailyQuizNextIcon")
                        .resizable()
                        .frame(width: 16, height: 16)
                }
                .padding(.horizontal, 14)
                .frame(height: 36)
                .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 4))
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.top, 16)
            }
            .padding(21)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
        .accessibilityValue("Small habits, repeated every day, quietly shape who we become.")
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 18, weight: .bold))
            .tracking(-0.36)
            .foregroundStyle(StudentPalette.ink)
            .frame(height: 27)
            .accessibilityAddTraits(.isHeader)
    }

    private func taskCard(title: String, count: Int, icon: String, iconSize: CGSize) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Image(icon)
                .resizable()
                .frame(width: iconSize.width, height: iconSize.height)
                .frame(width: 44, height: 44)
                .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .font(.system(size: 13))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text("\(count)")
                        .font(.system(size: 22, weight: .heavy))
                        .tracking(-0.66)
                        .foregroundStyle(StudentPalette.ink)
                    Text("단어")
                        .font(.system(size: 13, weight: .semibold))
                        .tracking(-0.15)
                        .foregroundStyle(StudentPalette.description)
                }
                .frame(height: 33)
            }
        }
        .padding(17)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        .overlay(alignment: .topTrailing) {
            Image("TeacherCardNextIcon")
                .resizable()
                .frame(width: 20, height: 20)
                .padding(.top, 17)
                .padding(.trailing, 13)
                .accessibilityHidden(true)
        }
    }
}

#Preview {
    ScrollView {
        StudentMainLearningSections(onAction: { _ in }, onWrongNote: { })
            .padding(20)
    }
}
