import SwiftUI

struct XPEntryRow: View {
    let entry: XPEntry

    var body: some View {
        HStack(spacing: 12) {
            categoryIcon

            VStack(alignment: .leading, spacing: 2) {
                Text(entry.title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(StudentPalette.ink)
                    .frame(height: 22.5)

                Text("\(entry.category.rawValue) · \(entry.time)")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(StudentPalette.description)
                    .frame(height: 19.5)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Text(entry.amount > 0 ? "+\(entry.amount)" : "\(entry.amount)")
                .font(.system(size: 16, weight: .heavy))
                .foregroundStyle(entry.amount < 0 ? StudentPalette.destructive : StudentPalette.ink)
                .fixedSize()
        }
        .tracking(-0.15)
        .lineLimit(1)
        .frame(height: 72)
        .accessibilityElement(children: .combine)
    }

    private var categoryIcon: some View {
        Group {
            if let icon = entry.category.icon {
                Image(icon.name)
                    .resizable()
                    .frame(width: icon.size.width, height: icon.size.height)
                    .offset(x: icon.x, y: icon.y)
                    .frame(width: 24, height: 24, alignment: .topLeading)
            } else {
                LearningFlashcardIcon()
            }
        }
        .frame(width: 44, height: 44)
        .background(StudentPalette.iconTile, in: RoundedRectangle(cornerRadius: 6))
        .accessibilityHidden(true)
    }
}
