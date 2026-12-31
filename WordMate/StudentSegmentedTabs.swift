import SwiftUI

struct StudentSegmentedTabs: View {
    let options: [String]
    @Binding var selection: String
    var fillsWidth = false

    var body: some View {
        let layout = fillsWidth
            ? AnyLayout(StudentFillRowLayout(spacing: 2))
            : AnyLayout(HStackLayout(spacing: 2))

        layout {
            ForEach(options, id: \.self) { option in
                let isSelected = option == selection

                Button {
                    selection = option
                } label: {
                    Text(option)
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(isSelected ? StudentPalette.ink : StudentPalette.muted)
                        .lineLimit(1)
                        .fixedSize()
                        .padding(.horizontal, 14)
                        .frame(maxWidth: fillsWidth ? .infinity : nil)
                        .frame(height: 32)
                        .background {
                            if isSelected {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(.white)
                                    .shadow(color: .black.opacity(0.25), radius: 1, y: 1)
                            }
                        }
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .padding(3)
        .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
    }
}
