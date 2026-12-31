import SwiftUI

struct PastSentenceList: View {
    let onSelect: (String) -> Void

    private let sentences = [
        ("11.07", "The best way to learn is to teach someone else.", true),
        ("11.06", "Mistakes are proof that you are trying.", true),
        ("11.05", "Curiosity is the engine of achievement.", false),
        ("11.04", "Every expert was once a beginner.", true)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("지난 문장")
                .font(.system(size: 18, weight: .bold))
                .tracking(-0.36)
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 27)
                .accessibilityAddTraits(.isHeader)

            VStack(spacing: 0) {
                ForEach(sentences, id: \.0) { date, sentence, isDone in
                    Button {
                        onSelect(date)
                    } label: {
                        row(date, sentence: sentence, isDone: isDone)
                    }
                    .buttonStyle(.plain)
                    .accessibilityElement(children: .combine)

                    if date != sentences.last?.0 {
                        StudentPalette.border.frame(height: 1)
                    }
                }
            }
            .padding(.horizontal, 21)
            .padding(.vertical, 5)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
    }

    private func row(_ date: String, sentence: String, isDone: Bool) -> some View {
        HStack(spacing: 14) {
            Text(date)
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(StudentPalette.muted)
                .frame(width: 40, alignment: .leading)

            Text(sentence)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(StudentPalette.ink)
                .frame(maxWidth: .infinity, alignment: .leading)

            if isDone {
                Image("DailyCheckIcon")
                    .frame(width: 20, height: 20)
                    .background(StudentPalette.lime, in: Circle())
                    .accessibilityLabel("퀴즈 완료")
            }
        }
        .tracking(-0.15)
        .lineLimit(1)
        .frame(height: 49)
        .contentShape(Rectangle())
    }
}
