import SwiftUI

struct ReminderSettings: View {
    @Binding var selectedDays: Set<String>
    let onSelectTime: () -> Void

    private let days = ["일", "월", "화", "수", "목", "금", "토"]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("알림 시간")
                    .font(.system(size: 15, weight: .semibold))

                Spacer(minLength: 8)

                Button(action: onSelectTime) {
                    Text("오후 08:00")
                        .font(.system(size: 15, weight: .semibold))
                        .frame(width: 140, height: 50)
                        .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
                        .contentShape(RoundedRectangle(cornerRadius: 6))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("알림 시간, 오후 8시")
            }

            VStack(alignment: .leading, spacing: 12) {
                Text("요일")
                    .font(.system(size: 15, weight: .semibold))
                    .frame(height: 22.5)

                HStack(spacing: 6) {
                    ForEach(days, id: \.self) { day in
                        dayButton(day)
                    }
                }
            }

            Text("그날 이미 학습했으면 리마인더는 오지 않아요.")
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(StudentPalette.muted)
                .frame(height: 18)
        }
        .tracking(-0.15)
        .lineLimit(1)
        .foregroundStyle(StudentPalette.ink)
        .padding(21)
    }

    private func dayButton(_ day: String) -> some View {
        let isSelected = selectedDays.contains(day)

        return Button {
            if isSelected {
                selectedDays.remove(day)
            } else {
                selectedDays.insert(day)
            }
        } label: {
            Text(day)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(isSelected ? StudentPalette.accentInk : StudentPalette.description)
                .frame(width: 36, height: 36)
                .background(
                    isSelected ? StudentPalette.lime : StudentPalette.control,
                    in: RoundedRectangle(cornerRadius: 4)
                )
                .contentShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(day)요일")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
