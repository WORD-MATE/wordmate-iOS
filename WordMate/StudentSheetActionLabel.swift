import SwiftUI

struct StudentSheetActionLabel: View {
    enum Style {
        case primary
        case destructive
        case secondary
        case plain
    }

    let title: String
    let style: Style

    init(_ title: String, style: Style) {
        self.title = title
        self.style = style
    }

    var body: some View {
        Text(title)
            .font(.system(size: 15, weight: .bold))
            .foregroundStyle(textColor)
            .frame(maxWidth: .infinity)
            .frame(height: 48)
            .background(fillColor, in: RoundedRectangle(cornerRadius: 6))
            .contentShape(RoundedRectangle(cornerRadius: 6))
    }

    private var textColor: Color {
        switch style {
        case .primary: Color(red: 11 / 255, green: 12 / 255, blue: 14 / 255)
        case .destructive: .white
        case .secondary: Color(red: 18 / 255, green: 20 / 255, blue: 23 / 255)
        case .plain: Color(red: 91 / 255, green: 98 / 255, blue: 108 / 255)
        }
    }

    private var fillColor: Color {
        switch style {
        case .primary: Color(red: 182 / 255, green: 224 / 255, blue: 42 / 255)
        case .destructive: Color(red: 193 / 255, green: 61 / 255, blue: 44 / 255)
        case .secondary: Color(red: 239 / 255, green: 241 / 255, blue: 243 / 255)
        case .plain: .clear
        }
    }
}
