import SwiftUI

struct XPDaySection: View {
    let day: XPDay

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text(day.title)
                    .fontWeight(.bold)
                    .foregroundStyle(StudentPalette.muted)
                Spacer(minLength: 8)
                Text("\(day.total >= 0 ? "+" : "")\(day.total) XP")
                    .fontWeight(.black)
                    .foregroundStyle(StudentPalette.description)
            }
            .font(.system(size: 13))
            .tracking(-0.15)
            .frame(height: 19.5)
            .padding(.horizontal, 4)
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.isHeader)

            VStack(spacing: 0) {
                ForEach(day.entries) { entry in
                    XPEntryRow(entry: entry)

                    if entry.id != day.entries.last?.id {
                        StudentPalette.border.frame(height: 1)
                    }
                }
            }
            .padding(.horizontal, 17)
            .padding(.vertical, 5)
            .background(StudentPalette.card, in: RoundedRectangle(cornerRadius: 8))
        }
    }
}
