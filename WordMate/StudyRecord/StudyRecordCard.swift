import SwiftUI

struct StudyRecordCard: View {
    let record: StudyRecord
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    StudentTag(title: record.mode)
                    Spacer(minLength: 8)
                    Text(record.date)
                        .font(.system(size: 13, weight: .regular))
                        .foregroundStyle(StudentPalette.muted)
                }
                .frame(height: 22)

                Text(record.title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 24)

                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Text("\(record.accuracy)%")
                        .font(.system(size: 24, weight: .heavy))
                        .tracking(-0.72)
                        .foregroundStyle(StudentPalette.ink)
                    Text(record.detail)
                        .font(.system(size: 13, weight: .regular))
                        .foregroundStyle(StudentPalette.muted)
                }
                .frame(height: 36)

                HStack(spacing: 2) {
                    Text("틀린 \(record.wrongCount)개 · 푼 단어 보기")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(StudentPalette.description)
                    Image("RecordChevronIcon")
                        .resizable()
                        .frame(width: 16, height: 16)
                        .accessibilityHidden(true)
                }
                .frame(height: 19.5)
                .padding(.top, 2)
            }
            .tracking(-0.15)
            .lineLimit(1)
            .padding(21)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
            .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }
}
