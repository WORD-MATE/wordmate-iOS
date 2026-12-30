import SwiftUI

struct MyActivityTiles: View {
    let onSelect: (String) -> Void

    private let items = [("연속 학습", "7", "일"), ("이번 주 순위", "23", "위"), ("대결 승리", "1", "회")]

    var body: some View {
        HStack(spacing: 8) {
            ForEach(items, id: \.0) { title, value, unit in
                Button {
                    onSelect(title)
                } label: {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(title)
                            .font(.system(size: 12, weight: .semibold))
                            .tracking(-0.15)
                            .foregroundStyle(StudentPalette.muted)
                            .frame(height: 18)

                        HStack(alignment: .firstTextBaseline, spacing: 4) {
                            Text(value)
                                .font(.system(size: 20, weight: .heavy))
                                .foregroundStyle(StudentPalette.ink)
                            Text(unit)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(StudentPalette.muted)
                        }
                        .tracking(-0.4)
                        .frame(height: 30)
                    }
                    .lineLimit(1)
                    .padding(.horizontal, 14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .frame(height: 76)
                    .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
                    .contentShape(RoundedRectangle(cornerRadius: 6))
                }
                .buttonStyle(.plain)
                .accessibilityElement(children: .combine)
            }
        }
    }
}
