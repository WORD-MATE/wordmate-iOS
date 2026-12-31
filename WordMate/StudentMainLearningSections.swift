import SwiftUI

struct StudentMainLearningSections: View {
    let onAction: (String) -> Void
    let onWrongNote: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            todayTasks
            continueLearning
            dailySentence
            dailyMissions
            ranking
        }
    }

    private var todayTasks: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("오늘 할 일")
            HStack(spacing: 10) {
                taskCard(title: "오늘의 복습", count: "12", icon: "arrow.clockwise", tint: Color(red: 76 / 255, green: 142 / 255, blue: 216 / 255))
                taskCard(title: "오답노트", count: "7", icon: "xmark.circle", tint: Color(red: 236 / 255, green: 93 / 255, blue: 101 / 255), wrongNote: true)
            }
        }
    }

    private var continueLearning: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                sectionTitle("이어서 학습")
                Spacer()
                StudentMainNoticeButton(title: "전체 단어팩", onAction: onAction) {
                    HStack(spacing: 4) {
                        Text("전체 단어팩")
                            .font(.system(size: 11, weight: .medium))
                        Image(systemName: "chevron.right")
                            .font(.system(size: 9, weight: .semibold))
                    }
                    .foregroundStyle(StudentMainPalette.muted)
                }
            }

            StudentMainNoticeButton(title: "수능 필수 영단어 Day 12", onAction: onAction) {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("수능 필수 영단어 Day 12")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(StudentMainPalette.ink)
                            Text("기본 단어팩 · 4지선다 · 영-한 · 12분부터")
                                .font(.system(size: 10, weight: .regular))
                                .foregroundStyle(StudentMainPalette.muted)
                        }
                        Spacer(minLength: 4)
                        Image(systemName: "chevron.right")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(StudentMainPalette.muted)
                    }

                    HStack(spacing: 8) {
                        ProgressView(value: 14, total: 24)
                            .tint(StudentMainPalette.lime)
                        Text("14 / 24")
                            .font(.system(size: 10, weight: .medium))
                            .foregroundStyle(StudentMainPalette.muted)
                    }
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(StudentMainPalette.card, in: RoundedRectangle(cornerRadius: 8))
            }
        }
    }

    private var dailySentence: some View {
        StudentMainNoticeButton(title: "오늘의 문장 퀴즈", onAction: onAction) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("오늘의 문장 · 11월 8일")
                        .font(.system(size: 10, weight: .regular))
                        .foregroundStyle(StudentMainPalette.muted)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(StudentMainPalette.muted)
                }
                (
                    Text("Small habits, ")
                    + Text("repeated every day").underline()
                    + Text(", quietly shape ")
                    + Text("who we become.").underline()
                )
                    .font(.system(size: 14, weight: .heavy))
                    .tracking(-0.2)
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(StudentMainPalette.ink)
                HStack {
                    Spacer()
                    Text("퀴즈 풀기  ›")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(StudentMainPalette.ink)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .frame(width: 97, height: 36)
                        .background(StudentMainPalette.lime, in: RoundedRectangle(cornerRadius: 4))
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(StudentMainPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
    }

    private var dailyMissions: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("일일 미션")
            VStack(spacing: 0) {
                missionRow(title: "대결 1회 참여", progress: "1/1", reward: "+15 XP 받기", isComplete: true)
                Divider().padding(.leading, 34)
                missionRow(title: "단어 20개 학습", progress: "14/20", reward: "+20 XP", isComplete: false)
                Divider().padding(.leading, 34)
                missionRow(title: "오늘의 문장 퀴즈", progress: "0/1", reward: "+10 XP", isComplete: false)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .background(StudentMainPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
    }

    private var ranking: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline) {
                HStack(spacing: 16) {
                    Text("23위")
                        .font(.system(size: 28, weight: .heavy))
                        .tracking(-0.4)
                    HStack(spacing: 2) {
                        Image(systemName: "arrow.up")
                            .font(.system(size: 8, weight: .bold))
                        Text("5")
                            .font(.system(size: 10, weight: .bold))
                    }
                    .foregroundStyle(Color(red: 67 / 255, green: 132 / 255, blue: 205 / 255))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 4)
                    .background(Color(red: 229 / 255, green: 241 / 255, blue: 253 / 255), in: RoundedRectangle(cornerRadius: 3))
                }
                Spacer()
                StudentMainNoticeButton(title: "전체 랭킹", onAction: onAction) {
                    HStack(spacing: 4) {
                        Text("전체 랭킹")
                            .font(.system(size: 12, weight: .medium))
                        Image(systemName: "chevron.right")
                            .font(.system(size: 10, weight: .semibold))
                    }
                    .foregroundStyle(StudentMainPalette.muted)
                }
            }

            VStack(spacing: 3) {
                rankingRow(place: "22", name: "양지우", xp: "450 XP", change: "+38", isCurrentUser: false)
                rankingRow(place: "23", name: "나", xp: "412 XP", change: "", isCurrentUser: true)
                rankingRow(place: "24", name: "양지우", xp: "401 XP", change: "−11", isCurrentUser: false)
            }
            .padding(.horizontal, 4)
            .padding(.vertical, 8)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(StudentMainPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 16, weight: .heavy))
            .tracking(-0.3)
            .accessibilityAddTraits(.isHeader)
    }

    @ViewBuilder
    private func taskCard(title: String, count: String, icon: String, tint: Color, wrongNote: Bool = false) -> some View {
        if wrongNote {
            Button(action: onWrongNote) {
                taskCardContent(title: title, count: count, icon: icon, tint: tint, wrongNote: true)
            }
            .buttonStyle(.plain)
            .accessibilityHint("오답노트를 엽니다.")
        } else {
            StudentMainNoticeButton(title: title, onAction: onAction) {
                taskCardContent(title: title, count: count, icon: icon, tint: tint)
            }
        }
    }

    private func taskCardContent(title: String, count: String, icon: String, tint: Color, wrongNote: Bool = false) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Group {
                    if wrongNote {
                        Image("WrongAnswersIcon")
                            .resizable()
                            .frame(width: 24, height: 24)
                            .frame(width: 28, height: 28)
                            .background(Color(red: 231 / 255, green: 234 / 255, blue: 238 / 255), in: RoundedRectangle(cornerRadius: 6))
                    } else {
                        Image(systemName: icon)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(tint)
                            .frame(width: 28, height: 28)
                            .background(tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 6))
                    }
                }
                .frame(width: 28, height: 28)
                .accessibilityHidden(true)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(StudentMainPalette.muted)
            }
            Text(title)
                .font(.system(size: 9, weight: .medium))
                .foregroundStyle(StudentMainPalette.muted)
            Text("\(count) 단어")
                .font(.system(size: 14, weight: .heavy))
        }
        .frame(maxWidth: .infinity, minHeight: 90, alignment: .leading)
        .padding(12)
        .background(StudentMainPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private func missionRow(title: String, progress: String, reward: String, isComplete: Bool) -> some View {
        StudentMainNoticeButton(title: title, onAction: onAction) {
            HStack(spacing: 8) {
                Image(systemName: isComplete ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(isComplete ? StudentMainPalette.lime : Color(red: 195 / 255, green: 200 / 255, blue: 207 / 255))
                    .frame(width: 20)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 5) {
                    HStack(spacing: 4) {
                        Text(title)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(StudentMainPalette.ink)
                        Spacer(minLength: 4)
                        Text(progress)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(StudentMainPalette.muted)
                    }
                    ProgressView(value: progressValue(for: progress), total: progressTotal(for: progress))
                        .tint(StudentMainPalette.lime)
                }
                Spacer(minLength: 4)
                Text(reward)
                    .font(.system(size: isComplete ? 13 : 12, weight: isComplete ? .bold : .medium))
                    .foregroundStyle(isComplete ? StudentMainPalette.ink : StudentMainPalette.muted)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .padding(.horizontal, isComplete ? 14 : 0)
                    .frame(width: isComplete ? 97 : nil, height: isComplete ? 36 : nil)
                    .background(isComplete ? StudentMainPalette.lime : .clear, in: RoundedRectangle(cornerRadius: isComplete ? 4 : 0))
            }
            .frame(height: 64)
            .contentShape(Rectangle())
        }
    }

    private func rankingRow(place: String, name: String, xp: String, change: String, isCurrentUser: Bool) -> some View {
        StudentMainNoticeButton(title: "랭킹 \(place)위 \(name)", onAction: onAction) {
            HStack(spacing: 8) {
                Text(place)
                    .font(.system(size: 14, weight: .semibold))
                    .frame(width: 20)
                Image(systemName: "person.fill")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(StudentMainPalette.muted)
                    .frame(width: 28, height: 28)
                    .background(Color(red: 232 / 255, green: 235 / 255, blue: 239 / 255), in: RoundedRectangle(cornerRadius: 6))
                    .accessibilityHidden(true)
                Text(name)
                    .font(.system(size: 14, weight: isCurrentUser ? .bold : .medium))
                    .foregroundStyle(StudentMainPalette.ink)
                Spacer()
                Text(xp)
                    .font(.system(size: 14, weight: .semibold))
                if !change.isEmpty {
                    Text(change)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(StudentMainPalette.muted)
                }
            }
            .padding(.horizontal, 12)
            .frame(height: 44)
            .background(isCurrentUser ? Color(red: 232 / 255, green: 234 / 255, blue: 237 / 255) : .clear, in: RoundedRectangle(cornerRadius: 8))
            .contentShape(Rectangle())
        }
    }

    private func progressValue(for progress: String) -> Double {
        Double(progress.split(separator: "/").first ?? "0") ?? 0
    }

    private func progressTotal(for progress: String) -> Double {
        Double(progress.split(separator: "/").last ?? "1") ?? 1
    }
}
