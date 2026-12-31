import SwiftUI

struct StudentMainMissions: View {
    let onAction: (String) -> Void

    var body: some View {
        VStack(spacing: 0) {
            row(title: "대결 1회 참여", count: 1, goal: 1, xp: 15)
            separator
            row(title: "단어 20개 학습", count: 14, goal: 20, xp: 20)
            separator
            row(title: "오늘의 문장 퀴즈", count: 0, goal: 1, xp: 10)
        }
        .padding(.horizontal, 21)
        .padding(.vertical, 5)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var separator: some View {
        Rectangle()
            .fill(StudentPalette.border)
            .frame(height: 1)
    }

    private func row(title: String, count: Int, goal: Int, xp: Int) -> some View {
        let isComplete = count >= goal

        return StudentMainNoticeButton(title: title, onAction: onAction) {
            HStack(spacing: 14) {
                checkMark(isComplete: isComplete)

                VStack(spacing: 8) {
                    HStack(spacing: 8) {
                        Text(title)
                            .font(.system(size: 15, weight: .bold))
                            .foregroundStyle(StudentPalette.ink)
                        Spacer(minLength: 0)
                        Text("\(count)/\(goal)")
                            .font(.system(size: 12))
                            .foregroundStyle(StudentPalette.muted)
                    }
                    .frame(height: 22.5)
                    StudentMainProgressBar(progress: Double(count) / Double(goal))
                }

                reward(xp: xp, isComplete: isComplete)
            }
            .tracking(-0.15)
            .lineLimit(1)
            .padding(.vertical, 14)
            .contentShape(Rectangle())
        }
        .accessibilityValue("\(goal) 중 \(count), \(xp) XP")
    }

    @ViewBuilder
    private func checkMark(isComplete: Bool) -> some View {
        if isComplete {
            Image("LearningCheckIcon")
                .resizable()
                .frame(width: 14, height: 14)
                .frame(width: 22, height: 22)
                .background(StudentPalette.lime, in: Circle())
        } else {
            Circle()
                .strokeBorder(Color(red: 196 / 255, green: 201 / 255, blue: 207 / 255), lineWidth: 1.5)
                .frame(width: 22, height: 22)
        }
    }

    @ViewBuilder
    private func reward(xp: Int, isComplete: Bool) -> some View {
        if isComplete {
            Text("+\(xp) XP 받기")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(StudentPalette.accentInk)
                .fixedSize()
                .padding(.horizontal, 14)
                .frame(minWidth: 96)
                .frame(height: 36)
                .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 4))
        } else {
            Text("+\(xp) XP")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(StudentPalette.muted)
                .frame(width: 96, alignment: .trailing)
        }
    }
}

#Preview {
    StudentMainMissions(onAction: { _ in })
        .padding(20)
}
