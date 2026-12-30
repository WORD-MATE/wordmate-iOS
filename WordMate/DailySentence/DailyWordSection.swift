import SwiftUI

struct DailyWordSection: View {
    let words: [DailyWord]
    @Binding var index: Int
    let onNotice: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("핵심 어휘")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
                .frame(height: 27)
                .accessibilityAddTraits(.isHeader)

            Text("\(index + 1) / \(words.count)")
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(StudentPalette.description)
                .frame(height: 20)
                .padding(.top, 2)

            DailyWordCard(
                number: index + 1,
                word: words[index],
                onListen: { onNotice("발음 듣기") },
                onFavorite: { onNotice("즐겨찾기") }
            )
            .padding(.top, 14)

            controls
                .padding(.top, 12)
        }
    }

    private var controls: some View {
        HStack {
            Button { index -= 1 } label: {
                label("이전", leadingIcon: "DailyPreviousIcon")
            }
            .disabled(index == 0)
            .opacity(index == 0 ? 0.35 : 1)

            Spacer(minLength: 8)

            HStack(spacing: 6) {
                ForEach(words.indices, id: \.self) { page in
                    Capsule()
                        .fill(page == index ? StudentPalette.lime : StudentPalette.selected)
                        .frame(width: page == index ? 18 : 6, height: 6)
                }
            }
            .accessibilityHidden(true)

            Spacer(minLength: 8)

            Button { index += 1 } label: {
                label("다음", trailingIcon: "DailyNextIcon")
            }
            .disabled(index == words.count - 1)
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.18), value: index)
    }

    private func label(_ title: String, leadingIcon: String? = nil, trailingIcon: String? = nil) -> some View {
        HStack(spacing: 8) {
            if let leadingIcon { Image(leadingIcon).accessibilityHidden(true) }
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(StudentPalette.ink)
            if let trailingIcon { Image(trailingIcon).accessibilityHidden(true) }
        }
        .padding(.horizontal, 14)
        .frame(height: 36)
        .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 4))
        .contentShape(RoundedRectangle(cornerRadius: 4))
    }
}
