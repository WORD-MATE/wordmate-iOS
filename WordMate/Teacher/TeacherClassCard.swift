import SwiftUI

struct TeacherClassSummary: Identifiable {
    let teacherClass: TeacherClass
    let studentCount: Int
    let studiedToday: Int
    let participation: Int
    let accuracy: Int
    let wordsPerStudent: Int

    var id: TeacherClass { teacherClass }

    static let samples: [TeacherClassSummary] = [
        .init(teacherClass: TeacherClass.assigned[0], studentCount: 18, studiedToday: 1,
              participation: 78, accuracy: 79, wordsPerStudent: 187),
        .init(teacherClass: TeacherClass.assigned[1], studentCount: 18, studiedToday: 3,
              participation: 83, accuracy: 79, wordsPerStudent: 181)
    ]
}

struct TeacherClassCard: View {
    let summary: TeacherClassSummary
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 33) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(summary.teacherClass.name)
                            .font(.system(size: 20, weight: .heavy))
                            .tracking(-0.4)
                            .foregroundStyle(StudentPalette.ink)
                            .frame(height: 30)

                        Text("\(summary.studentCount)명 · 오늘 \(studiedToday) 학습")
                            .font(.system(size: 13, weight: .regular))
                            .tracking(-0.15)
                            .foregroundStyle(StudentPalette.description)
                            .frame(height: 19.5)
                    }

                    Spacer(minLength: 8)

                    Image("TeacherCardNextIcon")
                        .padding(.top, 4)
                        .accessibilityHidden(true)
                }

                HStack(spacing: 8) {
                    stat("참여율", value: summary.participation, unit: "%")
                    stat("평균 정답률", value: summary.accuracy, unit: "%")
                    stat("1인당 단어", value: summary.wordsPerStudent, unit: "개")
                }
                .padding(.bottom, 15)
            }
            .padding(21)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
    }

    private var studiedToday: Text {
        Text("\(summary.studiedToday)명").fontWeight(.bold).foregroundStyle(StudentPalette.ink)
    }

    private func stat(_ title: String, value: Int, unit: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(size: 12, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.description)
                .frame(height: 18)

            TeacherValue(value: value, unit: unit, valueSize: 22, unitSize: 13)
                .frame(height: 33)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
