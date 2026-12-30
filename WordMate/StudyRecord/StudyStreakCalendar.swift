import SwiftUI

struct StudyStreakCalendar: View {
    let onChangeMonth: (String) -> Void

    private let studiedDays: Set<Int> = [1, 2, 3, 5, 6, 7, 8]
    private let today = 8
    private let dayCount = 30
    private let leadingBlanks = 6
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 4), count: 7)

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            streak
            monthBar
            grid
        }
        .padding(21)
        .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
    }

    private var streak: some View {
        HStack(spacing: 12) {
            Image("StreakFireIcon")
                .resizable()
                .frame(width: 24, height: 24)
                .frame(width: 44, height: 44)
                .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                Text("4일 연속 학습 중")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 24)
                Text("최장 기록 14일")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)
            }
            .tracking(-0.15)
            .lineLimit(1)
        }
        .accessibilityElement(children: .combine)
    }

    private var monthBar: some View {
        HStack(spacing: 2) {
            (
                Text("2026년 11월")
                + Text(" · 7일 학습").fontWeight(.medium).foregroundStyle(StudentPalette.muted)
            )
            .font(.system(size: 13, weight: .bold))
            .tracking(-0.15)
            .foregroundStyle(StudentPalette.ink)
            .lineLimit(1)

            Spacer(minLength: 8)

            monthButton("이전 달", icon: "CalendarPreviousIcon")
            monthButton("다음 달", icon: "CalendarNextIcon")
                .disabled(true)
                .opacity(0.3)
        }
        .padding(.trailing, -8)
        .frame(height: 32)
        .padding(.top, 20)
    }

    private func monthButton(_ title: String, icon: String) -> some View {
        Button {
            onChangeMonth(title)
        } label: {
            Image(icon)
                .resizable()
                .frame(width: 18, height: 18)
                .frame(width: 32, height: 32)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
    }

    private var grid: some View {
        LazyVGrid(columns: columns, spacing: 4) {
            ForEach(["월", "화", "수", "목", "금", "토", "일"], id: \.self) { weekday in
                Text(weekday)
                    .font(.system(size: 11, weight: .regular))
                    .tracking(-0.15)
                    .foregroundStyle(StudentPalette.muted)
                    .frame(height: 20.5, alignment: .top)
                    .accessibilityHidden(true)
            }

            ForEach(0..<leadingBlanks, id: \.self) { _ in
                Color.clear.aspectRatio(1, contentMode: .fit)
            }

            ForEach(1...dayCount, id: \.self) { day in
                dayCell(day)
            }
        }
        .padding(.top, 8)
    }

    private func dayCell(_ day: Int) -> some View {
        let isStudied = studiedDays.contains(day)
        let isFuture = day > today

        return RoundedRectangle(cornerRadius: 4)
            .fill(isStudied ? StudentPalette.lime : isFuture ? .clear : StudentPalette.control)
            .aspectRatio(1, contentMode: .fit)
            .overlay {
                Text("\(day)")
                    .font(.system(size: 12, weight: day == today ? .heavy : .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(isStudied ? StudentPalette.accentInk : StudentPalette.muted)
                    .opacity(isFuture ? 0.5 : 1)
            }
            .overlay(alignment: .bottom) {
                if day == today {
                    Circle()
                        .fill(StudentPalette.accentInk)
                        .frame(width: 4, height: 4)
                        .padding(.bottom, 4)
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("11월 \(day)일\(day == today ? ", 오늘" : "")")
            .accessibilityValue(isStudied ? "학습함" : isFuture ? "" : "학습하지 않음")
    }
}
